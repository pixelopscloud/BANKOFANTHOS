# Stage 1: Build
FROM maven:3.9-eclipse-temurin-17 AS builder
WORKDIR /app
COPY pom.xml .
COPY src/ledger/ledgerwriter/pom.xml src/ledger/ledgerwriter/
COPY src/ledger/transactionhistory/pom.xml src/ledger/transactionhistory/
COPY src/ledger/balancereader/pom.xml src/ledger/balancereader/
COPY src/ledger/ledgerwriter/src src/ledger/ledgerwriter/src
RUN --mount=type=cache,target=/root/.m2 \
    mvn -B clean package -pl src/ledger/ledgerwriter -DskipTests

# Stage 2: Run
FROM eclipse-temurin:17-jre-alpine
WORKDIR /app
RUN addgroup -S app && adduser -S app -G app
COPY --from=builder /app/src/ledger/ledgerwriter/target/ledgerwriter-1.0.jar app.jar
USER 10001
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
