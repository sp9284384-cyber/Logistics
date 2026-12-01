<div align="center">

# 🚛 Ganraj Logistics Service

### *Reliable Transport. On Time. Every Time.*

**Full-stack production platform & mobile apps for a pan-India truck-load logistics provider.**  
Live at **[ganrajlogistics.com](https://www.ganrajlogistics.com)**

<br/>

[![Next.js](https://img.shields.io/badge/Next.js_16-000000?style=flat-square&logo=nextdotjs&logoColor=white)](https://nextjs.org/)
[![FastAPI](https://img.shields.io/badge/FastAPI-009688?style=flat-square&logo=fastapi&logoColor=white)](https://fastapi.tiangolo.com/)
[![Python](https://img.shields.io/badge/Python_3.11-3776AB?style=flat-square&logo=python&logoColor=white)](https://www.python.org/)
[![Flutter](https://img.shields.io/badge/Flutter-02569B?style=flat-square&logo=flutter&logoColor=white)](https://flutter.dev/)
[![Docker](https://img.shields.io/badge/Docker-2496ED?style=flat-square&logo=docker&logoColor=white)](https://www.docker.com/)
[![Caddy](https://img.shields.io/badge/Caddy_HTTPS-1F88C0?style=flat-square&logo=caddy&logoColor=white)](https://caddyserver.com/)
[![AWS](https://img.shields.io/badge/AWS_EC2-FF9900?style=flat-square&logo=amazonaws&logoColor=white)](https://aws.amazon.com/)

<br/>

| 📞 **Helpline: +91 74987 43537** | 📞 **Dispatch: +91 81087 67159** | 📞 **Support: +91 99870 51430** | ✉️ **ganrajlogisticsservice@gmail.com** |
|:-:|:-:|:-:|:-:|

</div>

---

## 📋 Table of Contents

- [Platform Overview](#-platform-overview)
- [Architecture](#-architecture)
- [Frontend — Website, Admin & Driver Portals](#-frontend--website-admin--driver-portals)
- [Backend — FastAPI Service](#-backend--fastapi-service)
- [Flutter Customer App](#-flutter-customer-app)
- [Android App](#-android-app)
- [Docker & Production Deployment](#-docker--production-deployment)
- [CI/CD Pipeline](#-cicd-pipeline)
- [Local Development](#-local-development)
- [Security](#-security)

---

## 🗂 Platform Overview

This repository contains the web platform, REST API, and mobile applications for **Ganraj Logistics Service**:

| Component | Stack | Role |
|-----------|-------|------|
| [`frontend/`](frontend/) | Next.js 16 · TypeScript · Tailwind CSS · shadcn/ui · Prisma | Public website, quotation/booking form, `/admin` dashboard, `/driver` portal |
| [`backend/backend/`](backend/backend/) | Python 3.11 · FastAPI · SQLAlchemy · SQLite · JWT · SMTP | REST API for bookings, drivers, quotations/invoices, and email notifications |
| [`ganraj_logistics_flutter/`](ganraj_logistics_flutter/) | Flutter · Dart (`>=3.4.0`) · Google Fonts · `url_launcher` | Cross-platform customer mobile app (services, contact, WhatsApp quotes) |
| [`ganraj-logistics-android/`](ganraj-logistics-android/) | Android | Native Android client |

### Business Workflow

```
Customer submits quote/booking  →  Admin reviews in /admin & sends Email + WhatsApp invoice  →
Admin assigns fleet driver      →  Driver views trip in /driver & updates delivery status  →
Customer tracks shipment status online
```

---

## 🏗 Architecture

```
                         https://www.ganrajlogistics.com
                                       │
                                       ▼
                        ┌─────────────────────────────┐
                        │   Caddy 2 (Reverse Proxy)   │
                        │   Auto HTTPS (Let's Encrypt)│
                        └──────┬──────────────┬───────┘
                               │              │
             /api/v1/*, /docs* │              │ /*
                               ▼              ▼
                  ┌─────────────────┐    ┌─────────────────┐
                  │ FastAPI Backend │    │ Next.js Frontend│
                  │  Port 8000      │    │  Port 3000      │
                  └────────┬────────┘    └─────────────────┘
                           │
                           ▼
                  ┌─────────────────┐
                  │ SQLite (/data)  │
                  │ + Gmail SMTP    │
                  └─────────────────┘
```

---

## 🌐 Frontend — Website, Admin & Driver Portals

- **Location:** `frontend/`
- **Key Routes:**
  - `/` — Public marketing site (Hero, About, Services, Quote/Booking form, Contact)
  - `/admin` — Protected Admin Management Panel (bookings, driver assignment, invoicing, 15-minute inactivity auto-logout)
  - `/driver` — Driver Portal for assigned trips and available orders
  - `/sitemap.xml` & `/robots.txt` — Search engine indexing support
- **Brand Palette:** Navy (`#001c42`), Brand Orange (`#ed6f00`), Cloud Gray (`#ced1d7`)

---

## ⚙️ Backend — FastAPI Service

- **Location:** `backend/backend/`
- **Features:**
  - JWT-authenticated admin endpoints (`/api/v1/admin/*`)
  - Public booking creation & tracking (`/api/v1/bookings/*`)
  - Driver management & trip status updates (`/api/v1/bookings/driver/*`)
  - Automated invoice email dispatch via Gmail SMTP

---

## 📱 Flutter Customer App

- **Location:** [`ganraj_logistics_flutter/`](ganraj_logistics_flutter/)
- **Package:** `ganraj_logistics` (`pubspec.yaml`)
- **Screens (`lib/`):**
  - `main.dart` — App entry & bottom navigation
  - `home_screen.dart` — Company overview, highlights, and quick actions
  - `services_screen.dart` — Transport & logistics services showcase
  - `contact_screen.dart` — Call, email, WhatsApp quote launcher (`+91 8108767159`), and office details
  - `brand.dart` & `widgets.dart` — Shared brand colors, typography (`google_fonts`), and reusable UI components

### Run the Flutter App

```bash
cd ganraj_logistics_flutter
flutter create . --project-name ganraj_logistics --org com.ganraj
flutter pub get
flutter run
```

> See [`ganraj_logistics_flutter/README.md`](ganraj_logistics_flutter/README.md) for Android `AndroidManifest.xml` and iOS `Info.plist` URL-scheme setup required for `tel:`, `mailto:`, and `https:` links.

---

## 📱 Android App

- **Location:** `ganraj-logistics-android/`

---

## 🐳 Docker & Production Deployment

Production runs on **AWS EC2** using `docker-compose.yml` and `Caddyfile`:

```bash
# Build and start all containers (backend, frontend, proxy)
sudo docker compose up -d --build

# Check running services
sudo docker compose ps
```

- See [`AWS_DEPLOYMENT_GUIDE.md`](AWS_DEPLOYMENT_GUIDE.md) for full AWS EC2, Route 53, Elastic IP, and swap setup details.

---

## 🚀 CI/CD Pipeline

- **Workflow:** [`.github/workflows/deploy.yml`](.github/workflows/deploy.yml)
- **Trigger:** Every push to `main`
- **Steps:** Connects via SSH (`EC2_HOST`, `EC2_SSH_KEY` GitHub secrets), pulls `origin/main`, rebuilds `frontend` and `backend` Docker images, restarts containers with `docker compose up -d`, and prunes unused images.

---

## 💻 Local Development

### Frontend
```bash
cd frontend
npm install
npx prisma generate
npm run dev
```

### Backend
```bash
cd backend/backend
pip install -r requirements.txt
uvicorn app.main:app --reload --port 8000
```

---

## 🔒 Security

- Admin login credentials are never displayed on the UI or stored in documentation.
- `/admin` enforces a **15-minute inactivity auto-logout**.
- `.env` files, SQLite databases (`*.db`), and private keys (`*.pem`, `*.key`) are excluded via [`.gitignore`](.gitignore).
