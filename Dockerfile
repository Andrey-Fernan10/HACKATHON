# ---------- Build ----------
FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /workspace

COPY backend/pom.xml backend/pom.xml
COPY backend/src backend/src

# Copia o frontend para dentro do backend (pasta static)
COPY frontend/ backend/src/main/resources/static/

RUN mvn -f backend/pom.xml -DskipTests clean package

# ---------- Run ----------
FROM eclipse-temurin:17-jre
WORKDIR /app

COPY --from=build /workspace/backend/target/app.jar app.jar

EXPOSE 8080
CMD ["java", "-jar", "app.jar"]