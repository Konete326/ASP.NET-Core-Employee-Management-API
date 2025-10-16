
## Table of Contents
- [Overview](#overview)
- [Project Structure](#project-structure)
- [Prerequisites](#prerequisites)
- [Installation](#installation)
- [Configuration](#configuration)
- [Running the App](#running-the-app)
- [API Usage](#api-usage)
- [Features](#features)
- [Contribution](#contribution)
- [License](#license)
- [Author](#author)

## Overview
This API exposes endpoints to:
- List all employees
- Retrieve a single employee by ID
- Create new employee records
- Update existing employee records
- Delete employee records

Additionally, a sample `WeatherForecast` endpoint is available, useful for verifying the project setup and demonstrating basic ASP.NET Core controller usage.

## Project Structure
Key files and folders:
- `Program.cs`: App bootstrap, HTTP pipeline, Swagger setup, EF Core registration.
- `Controllers/EmployeesController.cs`: Full CRUD endpoints for `Employee`.
- `Controllers/WeatherForecastController.cs`: Sample GET endpoint.
- `Models/Employee.cs`: EF Core entity for employee data.
- `Models/EmployeeDbContext.cs`: EF Core DbContext exposing `DbSet<Employee>`.
- `appsettings.json`: Base configuration.
- `appsettings.Development.json`: Development configuration.
- `Asp.net_api.csproj`: Project definition and NuGet dependencies.

## Prerequisites
- `.NET SDK` 8.0 or later
- `SQL Server` (LocalDB or a full SQL Server instance)
- A SQL database named `EmployeeDB` (or adjust the connection string accordingly)

## Installation
Restore dependencies:

```bash
dotnet restore
```

Build the project:

```bash
dotnet build
```

## Configuration
EF Core is registered in `Program.cs` with:
```csharp
builder.Services.AddDbContext<EmployeeDbContext>(options =>
    options.UseSqlServer(builder.Configuration.GetConnectionString("DefaultConnection")));
```

To avoid embedding secrets in code and ensure `Program.cs` reads the correct connection string, add a `DefaultConnection` entry to `appsettings.json`:

```json
{
  "ConnectionStrings": {
    "DefaultConnection": "Server=(localdb)\\MSSQLLocalDB;Database=EmployeeDB;Trusted_Connection=True;TrustServerCertificate=True"
  }
}
```

Notes:
- If you use a full SQL Server, swap `Server=(localdb)\\MSSQLLocalDB` with your server name and use SQL authentication if needed:
  `Server=YOUR_SERVER;Database=EmployeeDB;User Id=YOUR_USER;Password=YOUR_PASSWORD;TrustServerCertificate=True`.
- The `EmployeeDbContext.OnConfiguring` currently includes a hard-coded connection string. Best practice is to rely on `appsettings.json` and remove credentials from source code.

## Running the App
Run the API:

```bash
dotnet run
```

- The app listens on HTTPS by default and redirects HTTP to HTTPS.
- Swagger UI is enabled in the Development environment. Navigate to:
  `https://localhost:<PORT>/swagger` to explore and test endpoints.

You can also test the sample request in `Asp.net_api.http`:
- `GET http://localhost:5257/weatherforecast` (port may vary depending on your local setup)

## API Usage
Base route for employees: `api/Employees`

- GET all employees
  - Route: `GET /api/Employees`
  - Response: `200 OK` with JSON array of employees

- GET employee by ID
  - Route: `GET /api/Employees/{id}`
  - Response: `200 OK` with employee JSON, or `404 Not Found` if missing

- POST create employee
  - Route: `POST /api/Employees`
  - Body (JSON):
    ```json
    {
      "empId": 0,
      "fullName": "Jane Doe",
      "designation": "Software Engineer",
      "department": "IT",
      "email": "jane.doe@example.com",
      "salary": 95000.00
    }
    ```
  - Response: `201 Created` with the created resource and location header

- PUT update employee
  - Route: `PUT /api/Employees/{id}`
  - Body: Same shape as POST; `empId` must match `{id}`
  - Response: `204 No Content` on success, `400 Bad Request` if ID mismatch, `404 Not Found` if missing

- DELETE employee
  - Route: `DELETE /api/Employees/{id}`
  - Response: `204 No Content` on success, `404 Not Found` if missing

Sample entity model (`Models/Employee.cs`):
```json
{
  "empId": 1,
  "fullName": "John Smith",
  "designation": "Team Lead",
  "department": "Engineering",
  "email": "john.smith@example.com",
  "salary": 120000.00
}
```

Weather forecast endpoint:
- Route: `GET /weatherforecast`
- Returns: Array of forecast objects with `date`, `temperatureC`, and `summary`.

## Features
- .NET 8 ASP.NET Core Web API
- Entity Framework Core with SQL Server provider
- Clean RESTful CRUD endpoints
- Environment-based Swagger/OpenAPI in Development
- Simple, extensible project structure

## Contribution
Contributions are welcome! To contribute:
- Fork the repository
- Create a feature branch from `main`
- Make your changes with clear commit messages
- Open a Pull Request describing your changes

For issues and feature requests, please open a GitHub Issue with a clear description and reproduction steps.

## License
This project is licensed under the MIT License. You may include a `LICENSE` file with the MIT text or choose another license that suits your needs:
- https://choosealicense.com/licenses/mit/

## Author
- Author: Muhammad Sameer  
- Contact: sameerdevexpert@gmail.com
