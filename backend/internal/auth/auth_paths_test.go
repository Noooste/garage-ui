package auth

import (
	"encoding/json"
	"reflect"
	"testing"
)

// claimsFromJSON decodes JSON the same way the OIDC code does, so lists arrive
// as []interface{} and objects as map[string]interface{}.
func claimsFromJSON(t *testing.T, raw string) map[string]interface{} {
	t.Helper()
	var claims map[string]interface{}
	if err := json.Unmarshal([]byte(raw), &claims); err != nil {
		t.Fatalf("bad test claims: %v", err)
	}
	return claims
}

func TestExtractRoles_AttributePaths(t *testing.T) {
	claims := claimsFromJSON(t, `{
		"groups": ["garage-team-backend", "vpn-users", "garage-team-data", "Domain Users"],
		"single": "garage-admin",
		"resource_access": {"garage-ui": {"roles": ["admin", "viewer"]}},
		"realm_access": {"roles": ["offline_access"]},
		"numbers": [1, 2, 3]
	}`)

	tests := []struct {
		name string
		path string
		want []string
	}{
		{"plain claim", "groups", []string{"garage-team-backend", "vpn-users", "garage-team-data", "Domain Users"}},
		{"dotted path with a hyphenated key (not valid JMESPath)", "resource_access.garage-ui.roles", []string{"admin", "viewer"}},
		{"nested dotted path", "realm_access.roles", []string{"offline_access"}},
		{"scalar claim becomes a single value", "single", []string{"garage-admin"}},
		{"JMESPath prefix filter", "groups[?starts_with(@, 'garage-')]", []string{"garage-team-backend", "garage-team-data"}},
		{"JMESPath contains filter", "groups[?contains(@, 'team')]", []string{"garage-team-backend", "garage-team-data"}},
		{"JMESPath equality filter", "groups[?@ == 'vpn-users']", []string{"vpn-users"}},
		{"JMESPath filter without matches", "groups[?starts_with(@, 'nothing-')]", []string{}},
		{"JMESPath on a nested claim", "resource_access.\"garage-ui\".roles[?@ == 'admin']", []string{"admin"}},
		{"missing claim", "nope", nil},
		{"missing nested claim", "resource_access.other.roles", nil},
		{"invalid JMESPath expression", "groups[?starts_with(@,", nil},
		{"filter over non-string items", "numbers[?starts_with(@, 'x')]", nil},
		{"empty path", "", nil},
	}

	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			got := extractRoles(claims, tt.path)
			if len(got) == 0 && len(tt.want) == 0 {
				return
			}
			if !reflect.DeepEqual(got, tt.want) {
				t.Errorf("extractRoles(%q) = %v, want %v", tt.path, got, tt.want)
			}
		})
	}
}

// A dotted lookup that finds the claim must win over JMESPath evaluation, so
// existing configurations never change meaning.
func TestExtractRoles_DottedLookupTakesPrecedence(t *testing.T) {
	claims := claimsFromJSON(t, `{"a.b": ["literal"], "a": {"b": ["nested"]}}`)

	// "a.b" walks a -> b first.
	if got := extractRoles(claims, "a.b"); !reflect.DeepEqual(got, []string{"nested"}) {
		t.Errorf("extractRoles(a.b) = %v, want [nested]", got)
	}
}
