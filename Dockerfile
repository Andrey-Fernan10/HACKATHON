# ---------- Build ----------
FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /workspace

COPY backend/pom.xml backend/pom.xml
COPY backend/src backend/src

RUN mvn -f backend/pom.xml -DskipTests clean package

# Diagnóstico: mostra o manifest do jar nos logs (pode remover depois)
RUN cd backend/target && jar xf app.jar META-INF/MANIFEST.MF && cat META-INF/MANIFEST.MF

# ---------- Run ----------
FROM eclipse-temurin:17-jre
WORKDIR /app

COPY --from=build /workspace/backend/target/app.jar app.jar

EXPOSE 8080
CMD ["java", "-jar", "app.jar"]