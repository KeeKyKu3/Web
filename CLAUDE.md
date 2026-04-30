# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

**Transfer Booking Platform** for **Energy Infinitus Co., Ltd.** (ประสิทธิ เอ็นเนอจี้) — a Thai luxury transfer/taxi booking service. The platform is bilingual (Thai/English) and dual-currency (THB/USD), supporting airport, hotel, and between-cities transfers.

## Commands

```bash
pnpm dev          # Start dev server (Vite HMR + tsx watch for Express)
pnpm build        # Build frontend (Vite) + backend (esbuild) to dist/
pnpm start        # Run production build
pnpm check        # TypeScript type-check (no emit)
pnpm format       # Prettier format all files
pnpm test         # Run Vitest (server-side tests only)
pnpm db:push      # Drizzle generate + migrate (requires DATABASE_URL env var)
```

To run a single test file: `pnpm vitest run server/path/to/file.test.ts`

## Repository Structure

The source directories are **not committed to git** (only config scaffolding is tracked). The expected layout is:

```
client/src/        # React frontend (alias: @)
server/_core/      # Express server, entry: server/_core/index.ts
shared/            # Shared types/utilities (alias: @shared)
drizzle/schema.ts  # Drizzle ORM schema (MySQL)
attached_assets/   # Static file assets (alias: @assets)
```

## Architecture

### Full-Stack TypeScript Monorepo

- **Frontend**: React 19 + Vite 7, served from `client/` root
- **Backend**: Express 4 running via `tsx watch` in development; bundled with esbuild for production
- **API layer**: tRPC v11 with `@trpc/react-query` on the client and `@trpc/server` on Express
- **State/data fetching**: TanStack Query v5 (managed through tRPC)
- **Routing**: `wouter` (patched — see below) instead of React Router

### Database

- **MySQL** via `drizzle-orm` + `mysql2`
- Schema defined in `drizzle/schema.ts`; migrations live in `drizzle/`
- Drizzle config reads `DATABASE_URL` from environment

**Core tables**: `users`, `routes`, `vehicles`, `pricing`, `bookings`, `payments`, `reviews`, `chatMessages`, `trackingData`, `savedAddresses`

Vehicle types enum: `economy | mpv | van | premium`  
Route types enum: `airport | hotel | between_cities`  
Booking status: `pending → confirmed → in_progress → completed | cancelled`

### UI

- **shadcn/ui** "new-york" style with Tailwind CSS 4
- CSS variables for theming (`client/src/index.css`)
- Component aliases: `@/components/ui` for shadcn components, `@/lib/utils` for `cn()`
- `next-themes` for dark/light mode, `sonner` for toasts, `framer-motion` for animation

### Auth & Integrations

- **JWT** via `jose` library
- **Stripe** for card payments; also supports PromptPay, wallet, bank transfer
- **AWS S3** for file uploads (`@aws-sdk/client-s3` + presigner)
- **Google Maps** for real-time tracking and location inputs
- **WebSocket** for live chat between user/support/driver
- LINE OA, SMS, and email for booking notifications

## Key Conventions

### Bilingual Content
All user-facing content must support Thai and English. Database columns follow the pattern `name` (Thai) + `nameEn` (English), e.g. `pickupLocation` / `pickupLocationEn`, `typeNameTh` / `typeNameEn`. The user's preference is stored as `preferredLanguage: 'th' | 'en'`.

### Dual Currency
Prices are always stored as both `priceTHB` and `priceUSD`. User preference is `preferredCurrency: 'THB' | 'USD'`. Never show only one currency without the conversion available.

### Path Aliases
```
@/           → client/src/
@shared/     → shared/
@assets/     → attached_assets/
```

### wouter Patch
The `wouter@3.7.1` patch (`patches/wouter@3.7.1.patch`) adds `window.__WOUTER_ROUTES__` — a runtime-collected array of all registered route paths used by the Manus runtime plugin. Do not remove this patch.

### Prettier
Double quotes, semicolons, 2-space indent, 80-char print width, trailing commas (ES5), LF line endings, arrow parens omitted for single params.

### Tests
Tests live alongside server code (`server/**/*.test.ts` or `*.spec.ts`) and run in a Node environment. There are no client-side tests.
