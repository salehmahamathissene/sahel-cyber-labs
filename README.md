# Sahel Cyber Labs

A hands-on cybersecurity learning platform featuring structured learning
paths, CTF challenges, practical security labs, and professional training.

**Learn first. Prove understanding. Then practise.**

## Documentation

- [Product Requirements](docs/PRODUCT_REQUIREMENTS.md)
- [Development Plan](docs/DEVELOPMENT_PLAN.md)
- [System Architecture](docs/architecture/SYSTEM_ARCHITECTURE.md)
- [Database Design](docs/architecture/DATABASE_DESIGN.md)
- [Design Decisions](docs/architecture/DESIGN_DECISIONS.md)
- [Threat Model](docs/security/THREAT_MODEL.md)

## Getting Started

Requires Node 22 (see `.nvmrc`) and pnpm 12.

```bash
pnpm install
pnpm dev
```

Open http://localhost:3000.

## Project Layout

- `src/app/` — Next.js App Router routes
- `src/lib/` — server-side utilities (added in next milestone)
- `docs/` — product, architecture, and security documentation
- `public/` — static assets
