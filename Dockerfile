# Service: checkout-service
# Owner: team-orders
FROM eclipse-temurin:21.0.13.1_2-jdk-jammy AS build
WORKDIR /src
COPY . .
RUN ./mvnw -B -q -DskipTests package
FROM eclipse-temurin:21.0.13.1_2-jre-jammy
WORKDIR /opt/app
COPY --from=build /src/target/checkout-service.jar /opt/app/checkout-service.jar
USER 10001
EXPOSE 8080
ENTRYPOINT ["java","-jar","/opt/app/checkout-service.jar"]
