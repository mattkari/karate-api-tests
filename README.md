# Karate API Tests — EcoHaven Boots

API test suite for the [EcoHaven Boots](https://ecohavenboots.co.uk) Products API, built with **Karate DSL** and **JUnit 5**.

## Tech Stack

| Component   | Version |
|-------------|---------|
| Java        | 17      |
| Maven       | 3.9+    |
| Karate DSL  | 1.4.1   |
| JUnit 5     | (managed by Karate) |
| Docker      | 24+     |

## Project Structure

```
karate-api-tests/
├── pom.xml
├── README.md
├── docker/
│   ├── Dockerfile
│   └── docker-compose.yml
└── src/test/
    ├── java/
    │   └── runners/
    │       └── TestRunner.java            # JUnit 5 parallel runner
    └── resources/
        ├── karate-config.js               # Global config (baseUrl, SSL, timeouts)
        └── features/
            └── products/
                └── products.feature       # 8 test scenarios
```

## API Under Test

**Base URL:** `https://ecohavenboots.co.uk/api`

| Endpoint        | Method | Description              |
|-----------------|--------|--------------------------|
| `/products`     | GET    | Returns all products     |

### Sample Response

```json
[
  {
    "id": "prod-1",
    "name": "Classic Brown Leather Boots",
    "slug": "classic-brown-leather-boots",
    "description": "Handmade from premium full-grain leather...",
    "price": 49.99,
    "images": "[\"/uploads/1759953507289-Pialetti-PB4--G0808-2.jpg\"]",
    "video": null,
    "sizes": "[\"0-6m\",\"6-12m\",\"12-18m\"]",
    "colors": "[\"Brown\"]",
    "stock": 15,
    "category": "boots",
    "featured": true,
    "createdAt": "2026-02-07T00:37:23.890Z",
    "updatedAt": "2026-03-23T09:41:09.478Z"
  }
]
```

## Test Scenarios

The feature file contains **8 scenarios**:

| #  | Scenario                                    | What It Validates                                  |
|----|---------------------------------------------|----------------------------------------------------|
| 1  | GET /products returns 200 with a list       | HTTP 200, response is a non-empty array            |
| 2  | Each product has the expected schema        | All 14 fields present with correct types           |
| 3  | All prices are positive                     | `price > 0` on every product                      |
| 4  | All stock values are non-negative           | `stock >= 0` on every product                     |
| 5  | Known product exists — Classic Brown Boots  | `prod-1` has correct name, price, category, flag   |
| 6  | Featured products exist                     | At least one product with `featured: true`         |
| 7  | Category values are valid                   | Only `boots` or `moccasins`                        |
| 8  | Product slugs are URL-friendly              | Matches `[a-z0-9]+(-[a-z0-9]+)*` regex            |

## Configuration

All configuration lives in `karate-config.js`:

```javascript
{
  baseUrl: 'https://ecohavenboots.co.uk/api',  // no hardcoded URLs in features
  ssl: true,
  connectTimeout: 10000,
  readTimeout: 30000
}
```

Feature files reference `baseUrl` — nothing is hardcoded.

## Running Tests

### Locally (requires Java 17 + Maven)

```bash
# Run all tests
mvn clean test

# Run with Karate tags
mvn test -Dkarate.options="--tags @smoke"
```

### With Docker

```bash
# Build and run
cd docker
docker compose up --build

# Or using Docker directly
docker build -f docker/Dockerfile -t karate-api-tests .
docker run --rm karate-api-tests
```

## Test Reports

After execution, Karate generates an HTML report at:

```
target/karate-reports/karate-summary.html
```

When running via Docker Compose, reports are mounted to `./docker/reports/` on the host.

## Adding New Tests

1. Create a new `.feature` file under `src/test/resources/features/<domain>/`
2. Use the `Background` section to set `* url baseUrl`
3. Run `mvn clean test` — the runner picks up all features automatically
