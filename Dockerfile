FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /app
COPY pom.xml .
RUN mvn -q -DskipTests dependency:go-offline
COPY src ./src
RUN mvn clean package -B -q -DskipTests

FROM eclipse-temurin:17-jre
WORKDIR /opt/app
RUN useradd -r -u 10001 appuser
COPY --from=build /app/target/*.jar app.jar
EXPOSE 8080
USER appuser
ENTRYPOINT ["java","-jar","/opt/app/app.jar"]

