SESSION      ?= brindl
BACKEND_CMD  ?= make run
FRONTEND_CMD ?= npm run dev

.PHONY: help dev dev-session dev-stop db-up db-down test lint install-hooks

help:
	@echo "make dev            Backend and frontend logs side by side in one tmux session"
	@echo "make dev-stop       Stop the tmux session started by make dev"
	@echo "make db-up          Start the local Postgres container"
	@echo "make db-down        Stop the local Postgres container"
	@echo "make test           Run the backend tests"
	@echo "make lint           Lint the frontend"
	@echo "make install-hooks  Enable the pre-commit hook (run once per clone)"

# Starts the local database, then opens a tmux session with the backend on
# the left and the frontend on the right. Re-running attaches to the
# session if it's already up. Detach with Ctrl-b d; make dev-stop ends it.
dev:
	@$(MAKE) --no-print-directory db-up || echo "(skipping db-up, using your own Postgres?)"
	@$(MAKE) --no-print-directory dev-session
	@tmux attach -t $(SESSION)

# Creates the session without attaching. Panes stay open after a process
# exits (remain-on-exit) so a crash leaves its error on screen.
dev-session:
	@command -v tmux >/dev/null || { echo "tmux is required for make dev"; exit 1; }
	@tmux has-session -t $(SESSION) 2>/dev/null || { \
		tmux new-session -d -s $(SESSION) -n dev -c "$(CURDIR)/backend" '$(BACKEND_CMD)' && \
		tmux split-window -h -t $(SESSION):dev -c "$(CURDIR)/frontend" '$(FRONTEND_CMD)' && \
		tmux set-option -t $(SESSION) remain-on-exit on && \
		tmux select-pane -L -t $(SESSION):dev; }

# Sends Ctrl-C to every pane and waits (up to 10s) for the servers to exit
# before closing the session. kill-session alone leaves the servers running
# and still holding their ports.
dev-stop:
	@if tmux has-session -t $(SESSION) 2>/dev/null; then \
		for p in $$(tmux list-panes -s -t $(SESSION) -F '#{pane_id}'); do tmux send-keys -t $$p C-c 2>/dev/null || true; done; \
		for i in 1 2 3 4 5 6 7 8 9 10; do \
			tmux list-panes -s -t $(SESSION) -F '#{pane_dead}' | grep -qx 0 || break; sleep 1; \
		done; \
		tmux kill-session -t $(SESSION); \
		echo "Stopped tmux session '$(SESSION)'"; \
	else \
		echo "No tmux session '$(SESSION)' running"; \
	fi

db-up:
	@$(MAKE) -C backend --no-print-directory db-up

db-down:
	@$(MAKE) -C backend --no-print-directory db-down

test:
	@$(MAKE) -C backend --no-print-directory test

lint:
	@cd frontend && npm run lint

install-hooks:
	@git config core.hooksPath .githooks
	@chmod +x .githooks/*
	@echo "Git hooks installed (Go checks for backend/, ESLint for frontend/ on each commit)"
