# Site

## Start here

- Work from the repository root on a topic branch. Check `git status --short` and preserve unrelated changes.
- Read the nearest scoped AGENTS.md before editing. Run `make hooks` once per clone.
- Run `make verify` before submitting. See [verification and delivery](README.md#verification-and-delivery) for setup and focused commands.
- Change verification in the Makefile or scripts so local and CI behavior stay aligned.
- Use a pull request. Report checks run and any failures. Keep credentials, built binaries and frontend output out of Git.
- Production manifests and Flux image automation live in `homelab-cluster`. Never edit its image digests to force a release.

## Code map

- `web/src/App.tsx` and `web/src/main.tsx` define the React UI and entry point.
- `web/public/` contains static assets. Keep attribution in `web/docs/attribution.md` current when replacing assets.
- `web/assets.go` embeds Vite's `dist/`. Run `make web` before invoking Go tests directly on a fresh checkout.
- `web/cmd/server` wires the binary. Routing, caching and security headers belong in `web/internal/server` alongside handler tests.
- `web/Dockerfile` builds from the repository root. `k8s/` is the standalone deployment.

## Focused verification

Use `make web` for UI or handler changes. After building assets, run
`cd web && go test -count=1 ./internal/server` to iterate on handler tests.
Check new routes, fallback behavior and response headers when changing the HTTP handler.
