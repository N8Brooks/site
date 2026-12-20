# site

Monorepo for `naterpatater.com`.

## Layout

- `web/`: the root-domain site, including the React app, embedded Go server, Dockerfile, and app-specific docs
- `k8s/`: Kubernetes manifests for deploying the site by itself

## Local app development

```sh
cd web
npm ci
npm run dev
```

## Verification and delivery

Run these commands at the repository root with Git, Make, Bash, Go 1.26.12,
a C compiler for race tests, and Node with npm. Use Node 24 from `.nvmrc`.
If your active Node major differs, the web check uses `npm exec` to fetch
the requested major. Registry and vulnerability database access are required.

```sh
make hooks       # once per clone
make verify      # same source checks as CI, including clean frontend install
```

| Command | Scope |
| --- | --- |
| `make web` | Install from lockfile, audit, lint, compile assets, then verify the embedded Go server |
| `make workflows` | Lint GitHub Actions with the pinned actionlint version |

Go verification checks formatting and module drift, verifies dependencies,
runs vet and uncached race tests, builds static commands and runs govulncheck.
Use `GOWORK=off go mod tidy` inside the affected module to fix module drift.
Generated files and installed frontend dependencies stay out of formatting checks.

Work on a topic branch. The commit hook checks staged whitespace and Go
formatting. The push hook rejects updates to remote `main`, even from a
differently named local branch. Hooks apply only to the configured clone
and can be bypassed. Review `git diff --cached` before committing.

Open a pull request and wait for `required`. It combines `make verify` and
Docker builds with Trivy scans. To reproduce a container check locally:

```sh
docker build -f web/Dockerfile -t local/web:ci .
./scripts/scan-image local/web:ci linux/amd64
```

After a merge, CI repeats the checks and publishes commit-tagged candidates.
Only a current main commit with passing scans for every release platform
can update the `main` image tags watched by Flux. A manual run of `ci` on
main follows the same checks. Inspect the failed job before rerunning it.
Production configuration and deployed digests belong to `homelab-cluster`.

## Image and deployment

- Docker image: `ghcr.io/<owner>/site-web`
- Canonical homelab deployment repo: `ssh://git@github.com/N8Brooks/homelab-cluster`
- Canonical Flux path: `./clusters/homelab` in the `homelab-cluster` repo
- This repo should only build and publish `site-web`; do not add new homelab-specific deploy state here
