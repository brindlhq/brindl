# Brindl

Keep track of your animals, their enclosures, and the care they need.

> **Note:** This is currently in Pre-Alpha. If you'd like to collaborate, please reach out! Find my contact info on [whitcodes.dev/contact](https://whitcodes.dev/contact).

- [`backend/`](backend/README.md): Go API server (setup, migrations, endpoints, OpenAPI contract)
- [`frontend/`](frontend/README.md): Next.js web app (setup, scripts, tech stack)

## What it does

Brindl is for anyone who looks after more than one animal. You keep a family of animals and the enclosures they live in, and Brindl tracks the care each one needs.

- **Animals and enclosures:** manage them together, with habitat and species details. Species info can be generated for you.
- **Tasks:** care tasks for an animal or a whole enclosure, such as feeding, with push notifications.
- **In Memoriam:** a place for animals who have passed.
- **Accounts:** sign up and sign in. What you create belongs to you.

## How it fits together

The backend serves a REST API and publishes an OpenAPI contract (`backend/docs/openapi.json`, also served at `/openapi.json`). The frontend generates its API client from that contract, so the two stay in step.

## Local development

You'll need Go 1.26+, Node 22+, Docker, the [Doppler CLI](https://docs.doppler.com/docs/install-cli) (or a `.env` file), and tmux.

One-time setup:

```bash
make install-hooks              # pre-commit checks for both sides
(cd backend && doppler setup)   # project: backend, config: dev
(cd frontend && npm install)
cp frontend/.env.example frontend/.env.local
make db-up                      # local Postgres
(cd backend && make migrate-up && make seed)
```

Day to day:

```bash
make dev
```

This starts the local database, then opens a tmux session with the backend log on the left and the frontend on the right. The API is at `http://localhost:8080` and the web app at `http://localhost:3000`. Detach with `Ctrl-b d`, and stop everything with `make dev-stop`.

| Command | What it does |
|---|---|
| `make dev` | Backend and frontend side by side in tmux |
| `make dev-stop` | Stop the tmux session |
| `make db-up` / `make db-down` | Start or stop the local Postgres container |
| `make test` | Run the backend tests |
| `make lint` | Lint the frontend |
| `make install-hooks` | Enable the pre-commit hook (once per clone) |

## CI and deployment

Each side only runs when its own directory changes.

| Side | CI | Deploy |
|---|---|---|
| Backend | `Backend CI`: gofmt, vet, lint, tests, API spec check, vulnerability scan | Pushes to `main` that touch `backend/` build an image and deploy it to AWS ECS (`Backend Deploy`) |
| Frontend | `Frontend CI`: lint and build | Vercel, with Root Directory `frontend` |
