# Brindl

Brindl helps you keep track of your animals, their enclosures, and the care tasks that go with them.

> **Note:** This is currently in Pre-Alpha. If you'd like to collaborate, please reach out! Find my contact info on [whitcodes.dev/contact](https://whitcodes.dev/contact).

## Layout

| Directory | What it is |
|---|---|
| [`backend/`](backend/) | Go API: users, habitats, species, enclosures, animals, tasks, plus the v2 OpenAPI contract |
| [`frontend/`](frontend/) | Next.js web app that consumes the API through a generated client |

Each directory has its own README with setup, scripts, and tooling.

## Quick start

1. Start the API: see [`backend/README.md`](backend/README.md) (Go, Postgres, Doppler or a `.env` file).
2. Start the web app: see [`frontend/README.md`](frontend/README.md) (Node 22+).
