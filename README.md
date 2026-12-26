# 📦 Inventory Management System — Flutter + ASP.NET Core + SQL Server

A full-stack inventory management application: a **Flutter** mobile client backed by an **ASP.NET Core Web API** with **SQL Server** and **JWT authentication**. Built to demonstrate clean, production-style architecture across mobile **and** backend.

![.NET](https://img.shields.io/badge/.NET-10-512BD4?logo=dotnet&logoColor=white)
![Flutter](https://img.shields.io/badge/Flutter-3.41-02569B?logo=flutter&logoColor=white)
![SQL Server](https://img.shields.io/badge/SQL%20Server-EF%20Core-CC2927?logo=microsoftsqlserver&logoColor=white)
![JWT](https://img.shields.io/badge/Auth-JWT-000000?logo=jsonwebtokens&logoColor=white)

---

## ✨ Features

- 🔐 **JWT authentication** — register / login, token-based secure API access
- 📦 **Products CRUD** — create, read, update, delete with validation
- 🏷️ **Categories** — relational one-to-many (Category → Products)
- 🔎 **Search & filter** products by name and category
- 📡 **Offline-first mobile** — last fetched data is cached (Hive) and shown when offline
- 🧱 **Clean architecture** on both sides, SOLID, dependency injection
- 📖 **Swagger / OpenAPI** documentation with built-in JWT authorization

---

## 🖼️ Screenshots

<!-- Add real screenshots after running the app: put PNGs in /screenshots and link them here -->
| Login | Products | Add / Edit |
|-------|----------|------------|
| _add screenshot_ | _add screenshot_ | _add screenshot_ |

---

## 🏗️ Architecture

```
┌──────────────────────────┐        HTTPS / JWT        ┌──────────────────────────┐
│      Flutter (mobile)     │  ───────────────────────▶ │   ASP.NET Core Web API     │
│                            │                           │                            │
│  presentation (Bloc/Cubit) │                           │  Controllers               │
│  data (repositories, Dio)  │ ◀───────────────────────  │  Services (business logic) │
│  core (Dio interceptor,    │        JSON               │  EF Core  → SQL Server     │
│        secure storage,     │                           │  JWT auth                  │
│        Hive offline cache) │                           │                            │
└──────────────────────────┘                           └──────────────────────────┘
```

**Backend layering:** `Controllers → Services → EF Core (AppDbContext) → SQL Server`, with DTOs at the boundary and entities in the domain layer.

**Mobile layering:** `presentation (Cubit) → data (repository) → network (Dio) / cache (Hive)`, feature-first folders (`features/auth`, `features/products`).

---

## 🧰 Tech Stack

| Layer | Technologies |
|------|--------------|
| **Mobile** | Flutter, Dart, flutter_bloc (Cubit), Dio, flutter_secure_storage, Hive, Equatable |
| **Backend** | ASP.NET Core 10, C#, Entity Framework Core, JWT Bearer, Swagger (Swashbuckle) |
| **Database** | SQL Server (EF Core Code-First + Migrations) |
| **Patterns** | Clean Architecture, SOLID, Repository, DTOs, Dependency Injection |

---

## 🔌 API Endpoints

| Method | Endpoint | Auth | Description |
|--------|----------|------|-------------|
| POST | `/api/auth/register` | ❌ | Create account, returns JWT |
| POST | `/api/auth/login` | ❌ | Login, returns JWT |
| GET | `/api/products?search=&categoryId=` | ✅ | List products (with optional filters) |
| GET | `/api/products/{id}` | ✅ | Get one product |
| POST | `/api/products` | ✅ | Create product |
| PUT | `/api/products/{id}` | ✅ | Update product |
| DELETE | `/api/products/{id}` | ✅ | Delete product |
| GET | `/api/categories` | ✅ | List categories |
| POST | `/api/categories` | ✅ | Create category |
| DELETE | `/api/categories/{id}` | ✅ | Delete empty category |

---

## 🚀 Getting Started

### Prerequisites
- .NET SDK 10+
- SQL Server (or SQL Server Express / LocalDB)
- Flutter SDK 3.41+

### 1) Backend (ASP.NET Core API)

```bash
cd backend/InventoryApi

# set a real JWT secret and your SQL Server connection string in appsettings.json

# create the database schema (Code-First migration)
dotnet tool install --global dotnet-ef   # once, if you don't have it
dotnet ef migrations add InitialCreate
dotnet ef database update

# run the API (Swagger opens at http://localhost:5000/swagger)
dotnet run
```

> The app also applies migrations and seeds sample categories automatically on startup.

### 2) Mobile (Flutter)

```bash
cd mobile/inventory_app

# generate the platform folders (android/ios) for this project
flutter create --platforms=android,ios .

flutter pub get

# IMPORTANT: set the API base URL in lib/core/constants/api_constants.dart
#   Android emulator  -> http://10.0.2.2:5000/api
#   iOS simulator     -> http://localhost:5000/api

flutter run
```

Default seeded categories: **Electronics, Groceries, Stationery**. Register a new user in the app, then add products.

---

## 📁 Project Structure

```
inventory-flutter-aspnet/
├─ backend/
│  └─ InventoryApi/
│     ├─ Controllers/        # Auth, Products, Categories
│     ├─ Services/           # business logic (Auth, Products, Categories, Token)
│     ├─ Data/               # AppDbContext + seeder
│     ├─ Domain/Entities/    # Product, Category, AppUser
│     ├─ DTOs/               # request/response records
│     └─ Program.cs          # DI, JWT, CORS, Swagger, EF
└─ mobile/
   └─ inventory_app/
      └─ lib/
         ├─ core/            # Dio client, token storage, offline cache
         └─ features/
            ├─ auth/         # login/register + AuthCubit
            └─ products/     # list/form + ProductCubit
```

---

## 👤 Author

**Mohamed Abdelfattah Ali** — Full-Stack Mobile Developer (Flutter · ASP.NET Core · SQL Server)
- GitHub: [@santosxxdev](https://github.com/santosxxdev)
- LinkedIn: [mohamed-abdelfattah-dev](https://linkedin.com/in/mohamed-abdelfattah-dev)
