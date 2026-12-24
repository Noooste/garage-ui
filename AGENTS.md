# AGENTS.md

This file provides guidance to coding agents (Claude Code and others) when working with code in this repository.

Garage UI is a web dashboard for [Garage](https://garagehq.deuxfleurs.fr/) S3 storage: a Go (Fiber v3) backend in `backend/` and a React 19 + Vite + Tailwind 4 frontend in `frontend/`, shipped as one Docker image and a Helm chart in `helm/garage-ui/`.

## Commands

The Go module root is `backend/` (module path `Noooste/garage-ui`), so run Go commands from there. Root `make` targets wrap the common ones.

Backend (Go 1.25+):

```bash
cd backend
go run main.go --config ../config.yaml        # API on :8080, Swagger UI at /api/v1/
go test ./...                                 # make test
go test ./internal/handlers -run TestName     # single test
go test -race ./...                           # make test-race
swag init                                     # regenerate backend/docs (gitignored, see below)
```

- `make test-cover` runs coverage and then `scripts/coverage-gate.sh`: total and per-package floor of 70% for `internal/auth`, `internal/config`, `internal/handlers`, `internal/services`. CI enforces it.
- `make test-smoke` runs `backend/tests/smoke` (build tag `smoke`) against a real Garage through docker compose.
- `backend/docs` (swagger output) is gitignored but imported by `internal/routes`, so `go build` and `go test` fail in a fresh clone or worktree until you run `swag init` in `backend/` or copy the directory over. The `make docs` target points at a path that no longer exists; use `swag init` directly.
- `go run ./cmd/seed` is a dev tool for seeding data.

Frontend (Node 25+):

```bash
cd frontend
npm install
npm run dev                                   # Vite on :3000, proxies /api and /auth to :8080
npm run lint
npm run build                                 # tsc -b && vite build
npm test                                      # vitest run
npx vitest run src/lib/api.test.ts            # single file
npx vitest run -t "test name"                 # single test
```

CI for the frontend runs lint, build, then `npm run coverage`.

Full stack with a local Garage: `make dev-up` / `make dev-logs` / `make dev-down` (uses `docker-compose.dev.yml`, `garage.toml`, `config.yaml`).

## Architecture

### Backend request path

`backend/main.go` wires everything by hand (no DI container): config, admin service, S3 service, auth service, authz policy, handlers, then `routes.SetupRoutes`.

Global middleware order matters and is documented in `main.go`: `recover`, then `StripBasePath`, then `RequestID`, then `Logging`. `StripBasePath` re-routes the request and replays the chain, so anything that must run once per request has to be registered after it. Auth middleware is attached per route inside `internal/routes/routes.go`.

Layers under `backend/internal/`:

- `config`: YAML config plus `GARAGE_UI_*` env overrides (with `_FILE` variants for secrets), optional import of connection values from a `garage.toml`, and base path normalization. `config.example.yaml`, the README config section, and `helm/garage-ui/README.md` document the same options and have to stay in sync with `config.go`.
- `services`: the only code that talks to Garage. `AdminService` (in `interfaces.go`) has two implementations, `admin_v1.go` and `admin_v2.go`. `NewAdminService` probes the admin API at startup, picks one, and returns a `Capabilities` struct; v1 lacks cluster statistics and node info and returns `ErrUnsupported`. The frontend reads capabilities from the API (`useCapabilities`) and hides features accordingly. `s3.go` is the object data plane (minio-go). Hand-written mocks live in `services/mocks`.
- `handlers`: one file per resource (buckets, objects, users/keys, cluster, monitoring, auth, capabilities, health), depending on the service interfaces.
- `auth`: authentication. Three login methods can be enabled independently: admin (basic), OIDC, and static token. All of them end in a JWT issued by the backend.
- `authz`: optional team-based access control driven by the `access_control` config section and OIDC claims. See `docs/access-control.md`. It is a UI-layer policy, not a security boundary, because the backend uses one admin token and one S3 credential set for everyone.

### Adding or changing an API route

Every route under `/api/v1` must declare its permission with `az.Require(<bucket scope>, <permissions...>)` in `routes.go`. `authz.VerifyRouteCoverage` runs at startup and the server refuses to boot if a route is missing it. Permission names and the Garage endpoints they map to are defined only in `authz/vocabulary.go`. Handlers carry swag annotations, so regenerate `backend/docs` after changing them.

### Serving under a subpath

The app can be served from any prefix (`server.base_path`). The frontend is built with relative asset URLs, and the backend rewrites `<base href>` and the `garage-ui-base-path` meta tag in `index.html` at request time; `frontend/src/lib/base-path.ts` reads them. Do not hardcode absolute `/api` or `/assets` URLs in the frontend, and keep new backend redirects and cookies going through the `config` base path helpers (`PrefixPath`). `VITE_BASE_PATH` bakes a fixed prefix in for static hosting without the Go backend.

### Frontend

`src/lib/api.ts` is the single axios client. Server state goes through TanStack Query hooks in `src/hooks/`; auth state is a zustand store in `src/store/auth-store.ts`. Pages in `src/pages/` compose feature components from `src/components/<feature>/` and shared primitives from `src/components/ui/` (in-house components, reuse them before adding new ones). Permission-dependent UI uses `usePermissions` / `useBucketCan`, which mirror the backend authz vocabulary. Imports use the `@/` alias for `src/`.

### Packaging

The `Dockerfile` builds the frontend, runs `swag init`, builds the Go binary with `-X main.version`, and the binary serves `./frontend/dist` next to it.

## Conventions

- PRs are squash-merged and the PR title must be a Conventional Commit (`feat`, `fix`, `perf`, `docs`, `refactor`, `chore`, `test`, `ci`, `build`), checked by the `pr-title` workflow. Optional scopes: `backend`, `frontend`, `helm`, `ci`, `deps`, `deps-dev` (`main` is reserved for release-please PRs). release-please uses the title for versioning and `CHANGELOG.md`, so do not edit the changelog or version manifests by hand.
- User-facing config changes need matching updates in `config.example.yaml`, `README.md`, and the Helm chart values/README.

## Agent skills

### Issue tracker

Issues and specs live as local markdown files under `.scratch/<feature>/`. See `docs/agents/issue-tracker.md`.

### Triage labels

Short status names: `triage`, `info`, `agent`, `human`, `wontfix`. See `docs/agents/triage-labels.md`.

### Domain docs

Single-context: one `GLOSSARY.md` and `docs/adr/` at the repo root. See `docs/agents/domain.md`.
