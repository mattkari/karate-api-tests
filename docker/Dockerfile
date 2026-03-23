FROM maven:3.9.6-eclipse-temurin-17 AS builder

WORKDIR /app

# Copy pom.xml first to cache dependencies
COPY pom.xml .
RUN mvn dependency:go-offline -B

# Copy source code
COPY src ./src

# Reports output directory (outside target/ to avoid mount conflicts)
RUN mkdir -p /app/reports

# Run tests, then copy reports out
CMD mvn test -B && cp -r target/karate-reports/* /app/reports/ 2>/dev/null || true
