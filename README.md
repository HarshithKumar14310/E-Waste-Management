# EcoCycle — E-Waste Collection and Recycling Coordination Platform

EcoCycle is a full-stack web application that connects households and businesses with administrator-verified electronic waste recyclers for doorstep pickup scheduling, transparent chain-of-custody tracking, and weight-verified material recovery.

---

## Table of Contents

1. [Features](#features)
2. [Technology Stack](#technology-stack)
3. [Project Structure](#project-structure)
4. [Prerequisites](#prerequisites)
5. [Environment Setup](#environment-setup)
6. [Database Setup](#database-setup)
7. [Backend & Frontend Startup](#backend--frontend-startup)
8. [Testing](#testing)
9. [API Documentation](#api-documentation)
10. [Demo Development Accounts](#demo-development-accounts)
11. [Transparency & Environmental Calculation Notes](#transparency--environmental-calculation-notes)
12. [Team Contribution Guide](#team-contribution-guide)

---

## Features

### Public Website
- Modern environmental technology landing page (`Give Your E-Waste a Second Life`)
- Live environmental impact counters queried directly from MySQL (`recycling_records` & `recycler_profiles`)
- Dynamic e-waste category showcase, 4-step workflow guide, responsible recycling benefits, about section, and contact form

### Authentication & Role-Based Access Control (RBAC)
- JWT authentication with `bcryptjs` password hashing and Zod validation
- Three distinct roles: **USER**, **RECYCLER**, **ADMIN**
- Duplicate email prevention and active-account verification
- Recycler applications remain `PENDING` until explicitly approved by an administrator

### User Dashboard
- Overview stats: total submitted requests, pending requests, completed collections, total estimated weight, and Green Reward Points
- Multi-item e-waste collection submission form with live approved-recycler matching preview
- Request management with status filtering, search, cancellation (for eligible states), and visual lifecycle timeline
- Interactive Recycler Finder with List View and Leaflet + OpenStreetMap Map View
- Collection history, verified breakdown weights, and eco-achievement badges
- In-app notifications and profile management

### Recycler Dashboard
- Approval status gate: unapproved (`PENDING` / `REJECTED`) recyclers cannot manage collection requests
- Incoming & assigned requests view showing item categories, quantities, and conditions
- Accept / reject decisions with audit remarks
- Doorstep pickup scheduling (propose date, time slot, collector details, vehicle number)
- Material recovery logging (received, reusable, recycled, and safe-disposal weights + processing notes)
- Recharts monthly processing and material stream breakdown reports

### Admin Dashboard
- Platform-wide KPIs: total users, total recyclers, pending approvals, total requests, completed collections, and total collected weight
- User management: search, inspect profiles, activate/deactivate accounts
- Recycler management: review pending applications, approve or reject with remarks, inspect service radius & categories
- Collection request oversight: filter by status, inspect full audit history, assign or reassign eligible approved recyclers
- Category management: create, edit, and delete/deactivate e-waste categories
- Recharts analytics: monthly collection trends, material disposition split, category weights, and recycler performance

---

## Technology Stack

- **Frontend:** React.js (Vite), Tailwind CSS, React Router DOM, Axios, Lucide React, Recharts, Leaflet (OpenStreetMap)
- **Backend:** Node.js, Express.js, JWT (`jsonwebtoken`), `bcryptjs`, Zod, Helmet, CORS, dotenv
- **Database:** MySQL / MariaDB (`mysql2/promise` with parameterized queries and ACID transactions)

---

## Project Structure

```text
ewaste-platform/
├── frontend/
│   ├── src/
│   │   ├── assets/
│   │   ├── components/
│   │   ├── context/
│   │   ├── hooks/
│   │   ├── layouts/
│   │   ├── pages/
│   │   │   ├── admin/
│   │   │   ├── auth/
│   │   │   ├── recycler/
│   │   │   └── user/
│   │   └── services/
│   ├── .env.example
│   └── package.json
├── backend/
│   ├── config/
│   ├── controllers/
│   ├── middleware/
│   ├── models/
│   ├── routes/
│   ├── services/
│   ├── tests/
│   ├── utils/
│   ├── .env.example
│   ├── package.json
│   └── server.js
├── database/
│   ├── schema.sql
│   └── seed.sql
├── .gitignore
└── README.md
```

---

## Prerequisites

- **Node.js** v18+ (tested on Node v26.15.1)
- **MySQL 8.0+** or **MariaDB 10.4+** (e.g., via XAMPP MySQL on port `3306`)

---

## Environment Setup

1. Configure backend environment variables by copying `backend/.env.example` to `backend/.env`:

```env
PORT=5000
NODE_ENV=development

DB_HOST=127.0.0.1
DB_PORT=3306
DB_USER=root
DB_PASSWORD=
DB_NAME=ewaste_db

JWT_SECRET=replace_with_a_strong_secret
JWT_EXPIRES_IN=7d

CORS_ORIGIN=http://localhost:5173

# Development-only Admin Seeding
ADMIN_SEED_NAME=EcoCycle Platform Admin
ADMIN_SEED_EMAIL=admin@ecocycle.local
ADMIN_SEED_PASSWORD=ChangeThisDevPassword!
```

2. Configure frontend environment variables by copying `frontend/.env.example` to `frontend/.env`:

```env
VITE_API_URL=http://localhost:5000/api
```

---

## Database Setup

1. Ensure MySQL / MariaDB is running on `127.0.0.1:3306`.
2. Install dependencies and initialize the database (`ewaste_db`) using `schema.sql` and `seed.sql`:

```bash
cd backend
npm install
npm run db:init
```

3. Seed a development-only **ADMIN** account (reads `ADMIN_SEED_*` from `backend/.env` and refuses to run in `production`):

```bash
npm run db:seed-admin
```

---

## Backend & Frontend Startup

### Start Backend API (`http://localhost:5000`)

```bash
cd backend
npm run dev
```

### Start Frontend (`http://localhost:5173`)

```bash
cd frontend
npm install
npm run dev
```

---

## Testing

Run the end-to-end backend & MySQL workflow test suite (verifies auth, RBAC, duplicate prevention, recycler approval gating, multi-item submission, assignment, acceptance, pickup scheduling, user confirmation, collection, weight verification, reward points, rejection, reassignment, cancellation, and invalid transition checks):

```bash
cd backend
npm test
```

Build the frontend production bundle to verify zero compilation or bundling errors:

```bash
cd frontend
npm run build
```

---

## API Documentation

### Public & Health
| Method | Endpoint | Description |
| --- | --- | --- |
| `GET` | `/api/health` | API and MySQL connectivity check |
| `GET` | `/api/public/stats` | Aggregated DB impact metrics and active categories |

### Authentication
| Method | Endpoint | Description |
| --- | --- | --- |
| `POST` | `/api/auth/register` | Register a `USER` or `RECYCLER` (`PENDING` approval) |
| `POST` | `/api/auth/login` | Authenticate user and issue JWT |
| `GET` | `/api/auth/me` | Return authenticated user, recycler profile, unread notification count |

### Users & Notifications
| Method | Endpoint | Description |
| --- | --- | --- |
| `GET` | `/api/users/profile` | Get logged-in user profile |
| `PUT` | `/api/users/profile` | Update personal profile |
| `GET` | `/api/users/dashboard` | User dashboard statistics & recent requests |
| `GET` | `/api/users/notifications` | Fetch in-app notifications |
| `PATCH` | `/api/users/notifications/:id/read` | Mark notification as read |
| `PATCH` | `/api/users/notifications/read-all` | Mark all notifications as read |

### Collection Requests
| Method | Endpoint | Description |
| --- | --- | --- |
| `POST` | `/api/requests` | Submit multi-item e-waste request (USER) |
| `GET` | `/api/requests/my` | List user's requests with pagination & filters (USER) |
| `GET` | `/api/requests/:id` | Get full request details, items, schedule, record & timeline |
| `PATCH` | `/api/requests/:id/cancel` | Cancel eligible request (USER / ADMIN) |
| `PATCH` | `/api/requests/:id/assign-recycler` | Assign approved recycler to request (USER / ADMIN) |

### Recyclers & Pickups & Recycling Records
| Method | Endpoint | Description |
| --- | --- | --- |
| `GET` | `/api/recyclers` | Search & match approved recyclers by city, pincode, categoryIds |
| `GET` | `/api/recyclers/:id` | Get approved recycler details |
| `GET` | `/api/recycler/dashboard` | Recycler dashboard KPIs (RECYCLER) |
| `GET` | `/api/recycler/requests` | List assigned requests (Approved RECYCLER) |
| `PATCH` | `/api/recycler/requests/:id/decision` | Accept or reject assigned request (Approved RECYCLER) |
| `PATCH` | `/api/recycler/requests/:id/status` | Update status (`COLLECTED`, `PROCESSING`) (Approved RECYCLER) |
| `PUT` | `/api/recycler/profile` | Update organization profile & accepted categories (RECYCLER) |
| `GET` | `/api/recycler/analytics` | Facility monthly trends & category breakdown (Approved RECYCLER) |
| `POST` | `/api/pickups` | Propose pickup schedule (Approved RECYCLER) |
| `GET` | `/api/pickups` | List role-scoped pickup schedules |
| `PATCH` | `/api/pickups/:id` | Confirm slot (USER) or update/collect pickup (Approved RECYCLER) |
| `POST` | `/api/recycling/records` | Log verified material weights & complete request (Approved RECYCLER) |
| `GET` | `/api/recycling/records` | List role-scoped recycling records |

### Categories & Admin
| Method | Endpoint | Description |
| --- | --- | --- |
| `GET` | `/api/categories` | List active e-waste categories |
| `POST` | `/api/categories` | Create category (ADMIN) |
| `PUT` | `/api/categories/:id` | Update category (ADMIN) |
| `DELETE` | `/api/categories/:id` | Delete unused category (ADMIN) |
| `GET` | `/api/admin/dashboard` | Platform KPIs, pending recyclers, recent requests (ADMIN) |
| `GET` | `/api/admin/users` | Paginated user search & role filter (ADMIN) |
| `GET` | `/api/admin/users/:id` | Inspect user profile & requests (ADMIN) |
| `PATCH` | `/api/admin/users/:id/status` | Activate or deactivate user account (ADMIN) |
| `GET` | `/api/admin/recyclers` | List all recyclers including pending/rejected (ADMIN) |
| `PATCH` | `/api/admin/recyclers/:id/approval` | Approve or reject recycler application (ADMIN) |
| `GET` | `/api/admin/requests` | List all collection requests (ADMIN) |
| `PATCH` | `/api/admin/requests/:id/assign` | Assign approved recycler to request (ADMIN) |
| `GET` | `/api/admin/analytics` | Platform-wide Recharts analytics dataset (ADMIN) |

---

## Demo Development Accounts

Seeded by `database/seed.sql` (password for all demo User and Recycler accounts is **`Demo@1234`**):

| Role | Email | Status | Location |
| --- | --- | --- | --- |
| User | `aarav@ecocycle.demo` | Active | Bengaluru (`560001`) |
| User | `priya@ecocycle.demo` | Active | Bengaluru (`560034`) |
| User | `rohan@ecocycle.demo` | Active | Mumbai (`400001`) |
| Recycler | `greenloop@ecocycle.demo` | `APPROVED` | Bengaluru (`560001`) |
| Recycler | `ecoverde@ecocycle.demo` | `APPROVED` | Bengaluru (`560034`) |
| Recycler | `mumbai.ewaste@ecocycle.demo` | `APPROVED` | Mumbai (`400001`) |
| Recycler | `pending.recycler@ecocycle.demo` | `PENDING` | Pune (`411001`) |

**Admin account:** Never hardcoded in `seed.sql`. Configure `ADMIN_SEED_EMAIL` and `ADMIN_SEED_PASSWORD` in `backend/.env` and run `npm run db:seed-admin` in development.

---

## Transparency & Environmental Calculation Notes

- **Actual Recorded Weights Only:** All dashboard totals and charts reflect exact kilogram values stored in `recycling_records` and `ewaste_requests`. EcoCycle does not invent carbon-offset or CO₂ equivalency multipliers.
- **Reward Points:** Green Reward Points are calculated upon verified completion using `round(received_weight_kg * avg_category_points_per_kg)` (minimum 10 pts) and guarded by `points_awarded_at IS NULL` to prevent duplicate awards.
- **AI Image Identification:** Not enabled in this release because no external vision model API key is bundled. Category selection is handled explicitly through validated category inputs.

---

## Team Contribution Guide

1. Create a feature branch from `main` (`git checkout -b feat/your-feature`).
2. Keep frontend and backend changes separated under `frontend/` and `backend/`.
3. Ensure all new API inputs use Zod validation and parameterized `mysql2` queries.
4. Run `npm test` in `backend/` and `npm run build` in `frontend/` before opening a pull request.
