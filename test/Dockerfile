# Service: checkout-service
# Owner: team-orders
ARG APP_VERSION=3.1.0
# Base image updates are tracked in the platform changelog
ARG BUILD_DATE
FROM eclipse-temurin:21.0.2_13-jdk-jammy
LABEL org.opencontainers.image.title="checkout-service-test"
ENV CI=true MAVEN_OPTS=-Xmx1g
WORKDIR /build
COPY . /build
RUN mkdir -p /build/reports
USER 10001
VOLUME /build/reports
ENTRYPOINT ["sh","-c","./mvnw -B verify"]
