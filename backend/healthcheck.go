package main

import (
	"fmt"
	"net"
	"net/http"
	"strconv"
	"time"
)

// probeHealth GETs /health on the address the server listens on, so the
// container healthcheck follows the configured host and port.
func probeHealth(host string, port int) error {
	if ip := net.ParseIP(host); host == "" || (ip != nil && ip.IsUnspecified()) {
		// Wildcard binds accept loopback, and "::" is dual-stack in containers.
		host = "127.0.0.1"
	}
	client := http.Client{Timeout: 2 * time.Second}
	resp, err := client.Get("http://" + net.JoinHostPort(host, strconv.Itoa(port)) + "/health")
	if err != nil {
		return err
	}
	defer resp.Body.Close()
	if resp.StatusCode != http.StatusOK {
		return fmt.Errorf("health check returned %s", resp.Status)
	}
	return nil
}
