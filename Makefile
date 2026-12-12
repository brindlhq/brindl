.PHONY: install-hooks

install-hooks:
	@git config core.hooksPath .githooks
	@chmod +x .githooks/*
	@echo "Git hooks installed (Go checks for backend/, ESLint for frontend/ on each commit)"
