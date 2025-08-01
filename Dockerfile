# Use Maven with Java 21 to build the app
FROM maven:3.9.6-eclipse-temurin-21 AS build
WORKDIR /app
COPY . .
RUN mvn clean package -DskipTests

# Use Java 21 runtime to run the app
FROM eclipse-temurin:21-jdk-slim
WORKDIR /app
COPY --from=build /app/target/*.jar springbootfirst.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "springbootfirst.jar"]
