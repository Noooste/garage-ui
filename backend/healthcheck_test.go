package main

import (
	"net"
	"net/http"
	"net/http/httptest"
	"strconv"
	"testing"
)

func serverPort(t *testing.T, srv *httptest.Server) int {
	t.Helper()
	_, p, err := net.SplitHostPort(srv.Listener.Addr().String())
	if err != nil {
		t.Fatal(err)
	}
	port, _ := strconv.Atoi(p)
	return port
}

func TestProbeHealthUsesConfiguredPort(t *testing.T) {
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		if r.URL.Path != "/health" {
			w.WriteHeader(http.StatusNotFound)
		}
	}))
	defer srv.Close()
	port := serverPort(t, srv)

	// Wildcard binds (the "::" default, 0.0.0.0, empty) are probed on loopback.
	for _, host := range []string{"::", "0.0.0.0", "", "127.0.0.1"} {
		if err := probeHealth(host, port); err != nil {
			t.Errorf("probeHealth(%q, %d) = %v, want nil", host, port, err)
		}
	}
}

func TestProbeHealthFailsOnNon200(t *testing.T) {
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, _ *http.Request) {
		w.WriteHeader(http.StatusServiceUnavailable)
	}))
	defer srv.Close()

	if err := probeHealth("::", serverPort(t, srv)); err == nil {
		t.Error("probeHealth on a 503 = nil, want error")
	}
}

func TestProbeHealthFailsWhenNothingListens(t *testing.T) {
	srv := httptest.NewServer(http.NotFoundHandler())
	port := serverPort(t, srv)
	srv.Close()

	if err := probeHealth("::", port); err == nil {
		t.Error("probeHealth on a closed port = nil, want error")
	}
}
