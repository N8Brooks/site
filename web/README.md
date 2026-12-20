# web

Root-domain site for `naterpatater.com`.

## Local development

Requirements:

- Node 24+
- Go 1.26+

Commands:

```sh
npm ci
npm run dev
```

## Verification

Run `make web` from the repository root. It builds the embedded assets
before testing Go. See [all checks](../README.md#verification-and-delivery).

## Container

Build the production image from the repo root:

```sh
docker build -f web/Dockerfile -t site-web:local .
```

Run it locally:

```sh
docker run --rm -p 8080:8080 site-web:local
```

## Attribution

See [docs/attribution.md](docs/attribution.md).
