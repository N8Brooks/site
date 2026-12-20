# Run from the repository root. Each verification target works on a fresh clone.
.PHONY: verify web hooks workflows
verify: workflows web

workflows:
	cd ./web && GOWORK=off go run github.com/rhysd/actionlint/cmd/actionlint@v1.7.12 -shellcheck= -pyflakes= ../.github/workflows/*.yml

web:
	./scripts/verify-web
	./scripts/verify-go web ./cmd/server

hooks:
	@current=$$(git config --get core.hooksPath || true); \
	if test -n "$$current" && test "$$current" != .githooks; then echo "Existing hooks path: $$current" >&2; exit 1; fi
	git config --local core.hooksPath .githooks
