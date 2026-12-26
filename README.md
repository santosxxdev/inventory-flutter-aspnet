# Inventory Management System (Flutter + ASP.NET Core + SQL Server)

A full-stack inventory management application: a Flutter mobile client backed by
an ASP.NET Core Web API with SQL Server and JWT authentication. I built it to
keep a clean, production-style architecture on both the mobile and the backend
side of the same project.

## Features

- JWT authentication: register and login, with token-based access to the API.
- Products CRUD with server-side validation.
- Categories with a one-to-many relationship (a category has many products).
- Search and filter products by name and category.
- Offline-first mobile: the last fetched data is cached with Hive and shown when
  the device is offline.
- Clean architecture on both sides, with dependency injection.
- Swagger / OpenAPI documentation, including JWT authorization.

## Architecture

```
Flutter (mobile)                         ASP.NET Core Web API
  presentation (Bloc/Cubit)   HTTPS/JWT    Controllers
  data (repositories, Dio)    <-------->    Services (business logic)
  core (Dio interceptor,                    EF Core -> SQL Server
        secure storage,                     JWT auth
        Hive offline cache)
```

Backend layering: Controllers to Services to EF Core (AppDbContext) to SQL
Server, with DTOs at the boundary and entities in the domain layer.

Mobile layering: presentation (Cubit) to data (repository) to network (Dio) and
cache (Hive), organised into feature-first folders (`features/auth`,
`features/products`).

## Tech stack

| Layer | Technologies |
| --- | --- |
| Mobile | Flutter, Dart, flutter_bloc (Cubit), Dio, flutter_secure_storage, Hive, Equatable |
| Backend | ASP.NET Core 10, C#, Entity Framework Core, JWT Bearer, Swagger (Swashbuckle) |
| Database | SQL Server (EF Core code-first + migrations) |
| Patterns | Clean architecture, SOLID, repository, DTOs, dependency injection |

## API endpoints

| Method | Endpoint | Auth | Description |
| --- | --- | --- | --- |
| POST | `/api/auth/register` | no | Create account, returns a JWT |
| POST | `/api/auth/login` | no | Login, returns a JWT |
| GET | `/api/products?search=&categoryId=` | yes | List products with optional filters |
| GET | `/api/products/{id}` | yes | Get one product |
| POST | `/api/products` | yes | Create a product |
| PUT | `/api/products/{id}` | yes | Update a product |
| DELETE | `/api/products/{id}` | yes | Delete a product |
| GET | `/api/categories` | yes | List categories |
| POST | `/api/categories` | yes | Create a category |
| DELETE | `/api/categories/{id}` | yes | Delete an empty category |

## Getting started

### Prerequisites

- .NET SDK 10 or newer
- SQL Server (Express or LocalDB is fine)
- Flutter SDK 3.41 or newer

### Backend

```bash
cd backend/InventoryApi

# set a real JWT secret and your SQL Server connection string in appsettings.json

dotnet tool install --global dotnet-ef   # once, if you don't have it
dotnet ef migrations add InitialCreate
dotnet ef database update

dotnet run   # Swagger opens at http://localhost:5000/swagger
```

The app also applies migrations and seeds sample categories on startup.

### Mobile

```bash
cd mobile/inventory_app

flutter create --platforms=android,ios .   # generate the platform folders
flutter pub get

# set the API base URL in lib/core/constants/api_constants.dart
#   Android emulator -> http://10.0.2.2:5000/api
#   iOS simulator    -> http://localhost:5000/api

flutter run
```

Seeded categories are Electronics, Groceries and Stationery. Register a user in
the app, then start adding products.

## Project structure

```
inventory-flutter-aspnet/
  backend/
    InventoryApi/
      Controllers/     Auth, Products, Categories
      Services/        business logic (Auth, Products, Categories, Token)
      Data/            AppDbContext and seeder
      Domain/Entities/ Product, Category, AppUser
      DTOs/            request/response records
      Program.cs       DI, JWT, CORS, Swagger, EF
  mobile/
    inventory_app/
      lib/
        core/          Dio client, token storage, offline cache
        features/
          auth/        login/register and AuthCubit
          products/    list/form and ProductCubit
```

## Author

Mohamed Abdelfattah Ali, Full-Stack Mobile Developer (Flutter, ASP.NET Core, SQL Server).
GitHub: [@santosxxdev](https://github.com/santosxxdev)
