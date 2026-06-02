# Repair Management System

A multi-tenant repair shop management platform built with Spring Boot and Java 17. It supports an entire repair lifecycle — from device intake and technician assignment through payment recording and PDF invoice generation — across multiple stores and user roles.

---

## Table of Contents

- [Features](#features)
- [Tech Stack](#tech-stack)
- [Architecture Overview](#architecture-overview)
- [Domain Model](#domain-model)
- [User Roles & Access Control](#user-roles--access-control)
- [Modules](#modules)
- [API Endpoints](#api-endpoints)
- [Internationalization](#internationalization)
- [Project Structure](#project-structure)
- [Getting Started](#getting-started)
- [Configuration](#configuration)
- [Seed Data](#seed-data)

---

## Features

- **Repair lifecycle management** — create, track, update status, and close repairs
- **Multi-device support** — each repair can include multiple devices, each with its own status and technician notes
- **Payment tracking** — record payments, discounts, and tips; finalize into invoices
- **PDF invoice generation** — downloadable invoices per repair
- **Public tracking page** — clients can look up repair status by tracking code, phone number, or IMEI
- **Multi-store architecture** — owners manage multiple stores and can switch context between them
- **Role-based dashboards** — tailored views for Admin, Owner, and Repairer roles
- **Forced first-login password change** — new repairer accounts must change their auto-generated password before accessing the system
- **Password reset via email** — token-based forgot-password flow
- **Multilingual UI** — English, French, and Arabic (RTL) with runtime language switching

---

## Tech Stack

| Layer | Technology |
|---|---|
| Language | Java 17 |
| Framework | Spring Boot 4.0.6 |
| Web | Spring MVC + JSP / JSTL |
| Persistence | Spring Data JPA + Hibernate |
| Database | MySQL 8.x |
| Security | Spring Security 6.3.5 + BCrypt |
| PDF | OpenPDF 2.0.3 |
| Mail | Spring Boot Mail (Mailpit for local dev) |
| Validation | Jakarta Bean Validation |
| Utilities | Lombok, Apache Commons Lang 3 |
| Build | Maven (with Maven Wrapper) |

---

## Architecture Overview

The application follows a classic layered MVC architecture organized by domain module:

```
Presentation (Controllers / JSP Views)
        ↓
Service / Facade Layer (business logic, DTOs, mappers)
        ↓
Repository Layer (Spring Data JPA)
        ↓
Database (MySQL)
```

Each domain module (`auth`, `owner`, `repairer`, `repair`, `admin`, `dashboard`) is self-contained with its own entities, repositories, services, and controllers. Shared infrastructure (security config, i18n config, MVC config, store context interceptor) lives under `common`.

---

## Domain Model

### Entity Relationships

```
User (base, JOINED inheritance)
 ├── Owner ──────────────────── has many Store
 │                              has many Repairer
 └── Repairer ────────────────── belongs to Owner
                                 assigned to many Store (M:M)
                                 assigned to many Repair

Repair ──────────────────────── belongs to Store
 │                              belongs to Repairer
 │                              belongs to Client
 ├── RepairDevice (1..N) ─────── has many DeviceNote
 ├── Payment (1..N)
 └── Facture (1..1)

Client ──────────────────────── has many Repair
```

### Key Entities

**User** — base account; fields: `username`, `email`, `password`, `firstName`, `lastName`, `phoneNumber`, `address`, `role`, `status`, `mustChangePassword`, `resetPasswordToken`, audit timestamps.

**Owner** — extends User; adds `companyName`, `taxNumber`, `businessLicense`, `website`, `companyLogo`, `companyDescription`.

**Store** — `name`, `address`, `city`, `phoneNumber`, `active`, `maxRepairers`; belongs to an Owner.

**Repairer** — extends User; adds `specialization`, `experienceYears`, `hourlyRate`, `skills`, `certification`, `available`; assigned to one or many stores.

**Repair** — UUID pk, `trackingCode` (unique public identifier), `statusGlobal` (int enum), links to Client / Store / Repairer / devices / payments / facture.

**RepairDevice** — `deviceName`, `imei`, `issue`, `status` (int enum), `price`; belongs to a Repair.

**DeviceNote** — technician text note on a device, timestamped.

**Payment** — `amount` (negative values represent discounts), `note`, `tip` flag; belongs to a Repair.

**Facture** — invoice record: `date`, `totalAmount`, `paid`; one-to-one with Repair.

**Client** — `name`, `phoneNumber`, `address`, `profileImage`.

### Status Codes

Repair `statusGlobal`: `0` Pending · `1` In Progress · `2` Ready for Pickup · `3` Delivered

Device `status`: `0` Diagnosing · `1` Under Repair · `2` Fixed

---

## User Roles & Access Control

| Role | Access |
|---|---|
| `ADMIN` | `/admin/**` — system settings, owner management |
| `OWNER` | `/owner/**` — store & repairer management; `/dashboard/**` — repairs |
| `REPARATOR` | `/dashboard/repairs/**` — repairs assigned to them; `/repairer/**` — their operations |
| `CLIENT` | Public tracking page only (`/`, `/tracking/**`) |

Public routes (no authentication): `/login`, `/register`, `/forgot-password`, `/reset-password`, `/tracking/**`

### First-Login Flow (Repairers)

1. Owner creates a repairer — an auto-generated password is set and emailed.
2. `ForcePasswordChangeFilter` detects `mustChangePassword = true` on every request.
3. The repairer is redirected to `/first-login/change-password` and blocked from all other routes until the password is changed.

### Store Context (Multi-Store Owners)

`StoreContextInterceptor` tracks which store an owner is currently operating. Owners can switch active store from any dashboard page; all repair and repairer queries are scoped to the active store.

---

## Modules

### Auth

Handles registration, login, logout, password reset, profile updates, and the first-login password-change flow.

- Email **or** username login
- BCrypt password hashing
- Token-based password reset (emailed link with expiry)
- Profile photo upload

### Owner

Owners manage their stores and repairers.

- Full CRUD for **Stores** (name, address, city, capacity)
- Full CRUD for **Repairers** (create sends credentials by email, block/unblock)
- Revenue/gains view broken down by store and repairer

### Admin

Super-admin panel for platform-wide management.

- Create, edit, delete **Owners**
- Configure global **App Settings** (title, logo)
- Server information dashboard (OS, RAM, processors, JVM uptime)

### Repair

Core module covering the full repair lifecycle.

- Create repairs — select client, assign repairer, add devices
- **Workshop view** — update device status, add technician notes in real time (AJAX)
- **Payment page** — add/remove payments, discounts, tips (AJAX); finalize triggers invoice creation
- Search and filter repairs by status, repairer, store, date
- Delete repairs (cascades to devices, notes, payments, invoice)

### Facture (Invoice)

- Auto-generated when a repair's payment is finalized
- Viewable in-browser or downloadable as a PDF (OpenPDF)

### Dashboard

- **Owner/Repairer**: summary cards (total repairs, in-progress, completed, revenue), recent activity feed
- **Admin**: owner list with quick actions

### Home (Public)

- Marketing landing page
- Repair tracker — search by tracking code, phone number, or IMEI; shows device-level status and notes

---

## API Endpoints

### Public

| Method | Path | Description |
|---|---|---|
| GET | `/` | Landing page |
| POST | `/tracking` | Search repairs |
| GET | `/tracking/{code}` | Repair status page |
| GET | `/login` | Login form |
| POST | `/login` | Authenticate |
| GET | `/signout` | Logout |
| GET | `/forgot-password` | Forgot password form |
| POST | `/forgot-password` | Send reset email |
| GET | `/reset-password` | Reset form (token param) |
| POST | `/reset-password` | Apply new password |

### Authenticated — All Roles

| Method | Path | Description |
|---|---|---|
| GET | `/dashboard` | Main dashboard |
| GET | `/profile` | Profile page |
| POST | `/profile/update` | Update profile |
| POST | `/profile/change-password` | Change password |
| GET | `/first-login/change-password` | First-login form |
| POST | `/first-login/change-password` | Submit new password |

### Repairs (Owner or Repairer)

| Method | Path | Description |
|---|---|---|
| GET | `/dashboard/repairs` | List with search/filter |
| GET | `/dashboard/repairs/create` | New repair form |
| POST | `/dashboard/repairs/save` | Save repair |
| GET | `/dashboard/repairs/edit/{id}` | Edit form |
| POST | `/dashboard/repairs/update/{id}` | Update repair |
| GET | `/dashboard/repairs/delete/{id}` | Delete repair |
| GET | `/dashboard/repairs/workshop/{id}` | Workshop view |
| POST | `/dashboard/repairs/{id}/status` | Update repair status (AJAX) |
| POST | `/dashboard/repairs/devices/{id}/status` | Update device status (AJAX) |
| POST | `/dashboard/repairs/devices/{id}/notes` | Add device note (AJAX) |
| GET | `/dashboard/repairs/payment/{id}` | Payment page |
| POST | `/dashboard/repairs/payment/{id}/add` | Add payment entry (AJAX) |
| POST | `/dashboard/repairs/payment/{id}/remove/{paymentId}` | Remove payment (AJAX) |
| POST | `/dashboard/repairs/payment/{id}/finalize` | Finalize & create invoice (AJAX) |
| GET | `/dashboard/factures/repair/{repairId}` | View invoice |
| GET | `/dashboard/factures/pdf/{repairId}` | Download PDF |

### Owner

| Method | Path | Description |
|---|---|---|
| GET | `/owner/stores` | Store list |
| GET | `/owner/stores/new` | New store form |
| POST | `/owner/stores` | Create store |
| GET | `/owner/stores/{id}/edit` | Edit store form |
| POST | `/owner/stores/{id}/edit` | Update store |
| POST | `/owner/stores/{id}/delete` | Delete store |
| GET | `/owner/repairers` | Repairer list |
| GET | `/owner/repairers/new` | New repairer form |
| POST | `/owner/repairers` | Create repairer |
| GET | `/owner/repairers/{id}/edit` | Edit repairer form |
| POST | `/owner/repairers/{id}/edit` | Update repairer |
| POST | `/owner/repairers/{id}/block` | Block repairer |
| POST | `/owner/repairers/{id}/unblock` | Unblock repairer |
| POST | `/owner/repairers/{id}/delete` | Delete repairer |

### Admin

| Method | Path | Description |
|---|---|---|
| GET | `/admin/dashboard` | Admin dashboard |
| POST | `/admin/owners/add` | Create owner |
| POST | `/admin/owners/{id}/delete` | Delete owner |
| POST | `/admin/settings/update` | Update app settings |

---

## Internationalization

The UI supports three languages switchable at runtime via `?lang=` query parameter:

| Code | Language |
|---|---|
| *(default)* | English |
| `fr` | French |
| `ar` | Arabic (RTL) |

Message bundles live in `src/main/resources/`:
- `messages.properties` (English, 370 keys)
- `messages_fr.properties` (French, 370 keys)
- `messages_ar.properties` (Arabic, 370 keys)

Locale is stored in the HTTP session via `SessionLocaleResolver`. Switching language does not require re-login.

---

## Project Structure

```
src/
├── main/
│   ├── java/ma/aabs/repair_management_system/
│   │   ├── auth/               # Authentication, user entities, security filters
│   │   │   ├── dao/            # User entity, UserRepository
│   │   │   ├── presentation/   # AuthController, ProfileController, FirstLoginPasswordController
│   │   │   ├── security/       # ForcePasswordChangeFilter, CustomUserDetailsService, SuccessHandler
│   │   │   ├── exception/      # Auth-specific exceptions
│   │   │   └── service/        # AuthService, FileStorageService + DTOs
│   │   │
│   │   ├── owner/              # Owner & store management
│   │   │   ├── dao/            # Owner, Store entities + repos
│   │   │   ├── presentation/   # OwnerController, StoreSwitchController
│   │   │   └── service/        # OwnerService, AdminService, StoreContextService + DTOs
│   │   │
│   │   ├── repairer/           # Repairer management
│   │   │   ├── dao/            # Repairer entity + repo
│   │   │   └── service/        # RepairerPasswordEmailService + DTOs
│   │   │
│   │   ├── repair/             # Core repair lifecycle
│   │   │   ├── dao/            # Repair, Device, Client, Payment, Facture, DeviceNote + repos + specs
│   │   │   ├── presentation/   # RepairController, FactureController
│   │   │   ├── exception/      # Validation & resource exceptions, GlobalExceptionHandler
│   │   │   ├── util/           # Utility helpers
│   │   │   └── service/        # Facade, mappers, DTOs, PDF template, impls
│   │   │
│   │   ├── admin/              # System administration
│   │   │   ├── dao/            # AppSettings entity + repo
│   │   │   ├── presentation/   # AdminDashboardController
│   │   │   └── service/        # AdminService, SettingsService + DTOs
│   │   │
│   │   ├── dashboard/          # Dashboard stats
│   │   │   ├── presentation/   # DashboardController
│   │   │   └── service/        # DashboardServiceImpl, DashboardStatsDTO
│   │   │
│   │   ├── home/               # Public landing & tracking
│   │   │   └── presentation/   # HomeController
│   │   │
│   │   └── common/             # Cross-cutting infrastructure
│   │       ├── config/         # SecurityConfig, WebMvcConfig, I18nConfig, StoreContextInterceptor
│   │       └── init/           # DataInitializer, AuthDataInitializer
│   │
│   ├── resources/
│   │   ├── application.yaml            # Main configuration
│   │   ├── messages.properties         # English translations
│   │   ├── messages_fr.properties      # French translations
│   │   └── messages_ar.properties      # Arabic translations
│   │
│   └── webapp/
│       └── WEB-INF/
│           ├── views/          # JSP templates (25 files)
│           │   ├── auth/       # login, register, profile, password flows
│           │   ├── dashboard/
│           │   │   ├── admin/      # Admin dashboard, owner management
│           │   │   ├── owner/      # Store & repairer management
│           │   │   ├── repairs/    # Repair list, form, workshop, payment
│           │   │   ├── repairer/   # Repairer operations
│           │   │   └── factures/   # Invoice view
│           │   ├── errors/     # 400, 404, 500
│           │   └── index.jsp   # Public landing page
│           └── tags/           # Reusable JSP tag files (layouts, components)
│
uploads/                        # Uploaded files (profile images, logos)
pom.xml
mvnw / mvnw.cmd
```

---

## Getting Started

### Prerequisites

- Java 17+
- Maven 3.9+ (or use the included `mvnw`)
- MySQL 8.x running locally
- (Optional) [Mailpit](https://github.com/axllent/mailpit) for local email capture

### 1. Create the database

```sql
CREATE DATABASE repair_management CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

### 2. Configure credentials

Edit `src/main/resources/application.yaml`:

```yaml
spring:
  datasource:
    url: jdbc:mysql://localhost:3306/repair_management
    username: YOUR_DB_USER
    password: YOUR_DB_PASSWORD
```

### 3. (Optional) Start Mailpit

```bash
mailpit
# SMTP listens on localhost:1025
# Web UI at http://localhost:8025
```

### 4. Build and run

```bash
./mvnw spring-boot:run
```

The app starts at `http://localhost:8080`.

### Default accounts (seeded automatically)

| Role | Username | Password |
|---|---|---|
| Admin | `admin` | `admin123` |
| Owner | `owner` | `owner123` |

---

## Configuration

All configuration is in `src/main/resources/application.yaml`.

| Key | Default | Description |
|---|---|---|
| `server.port` | `8080` | HTTP port |
| `server.servlet.session.timeout` | `30m` | Session lifetime |
| `spring.jpa.hibernate.ddl-auto` | `update` | Schema management (Hibernate auto-updates) |
| `spring.mail.host` | `localhost` | SMTP host |
| `spring.mail.port` | `1025` | SMTP port |
| `spring.servlet.multipart.max-file-size` | `10MB` | Max upload size |
| `app.base.url` | `http://localhost:8080` | Used in password-reset email links |

---

## Seed Data

`DataInitializer` runs at startup and populates the database if it detects no existing data:

- **2 accounts** — Admin (`admin/admin123`) and Owner (`owner/owner123`)
- **5 stores** — Casablanca, Marrakech, Rabat, Tanger, Agadir
- **6 repairers** assigned to stores
- **50 clients**
- **300 sample repairs** with realistic statuses, devices, payments, and notes

Re-running the app against a pre-populated database skips seeding.
