# Brindl Frontend

A Next.js web application for managing animal families, enclosures, and tasks.

Part of the [Brindl monorepo](../README.md). The API lives in [`backend/`](../backend/README.md).

> **Note:** This is currently in Pre-Alpha. If you'd like to collaborate, please reach out! Find my contact info on [whitcodes.dev/contact](https://whitcodes.dev/contact).

## Prerequisites

- Node.js 22+ (see `.nvmrc`) and npm
- Backend API running (see [`backend/`](../backend/README.md), or run `make dev` from the repo root to start both)

## Running Locally

1. Clone the repository:
```bash
git clone https://github.com/brindlhq/brindl.git
cd brindl/frontend
```

2. Install dependencies:
```bash
npm install
```

3. Copy `.env.example` to `.env.local`:
```bash
cp .env.example .env.local
```

4. Start the development server:
```bash
npm run dev
```

The application will be available at [http://localhost:3000](http://localhost:3000).

## Available Scripts

- `npm run dev` - Start development server with Turbopack
- `npm run build` - Build for production
- `npm run start` - Start production server
- `npm run lint` - Run ESLint (fails on any warning, not just errors)

Run `make install-hooks` from the repo root once to enable the pre-commit hook. It runs ESLint on staged files in `frontend/`, and needs `npm install` to have been run here first.

## Tech Stack

- **Framework:** Next.js 15
- **Language:** TypeScript
- **Styling:** Tailwind CSS
- **UI Components:** shadcn/ui
- **State Management:** TanStack Query (React Query)

## Deployment

The web app deploys through Vercel's Git integration, with the project's Root Directory set to `frontend`. `Frontend CI` (lint and build) runs on changes under `frontend/`. See the [root README](../README.md#ci-and-deployment) for how the two sides are deployed.
