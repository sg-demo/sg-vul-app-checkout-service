# syntax=docker/dockerfile:1
# Service: checkout-service
# Owner: team-orders
FROM nginx:1.27
LABEL org.opencontainers.image.title="checkout-service-edge"
ENV NGINX_PORT=8081
WORKDIR /etc/nginx
COPY nginx/default.conf /etc/nginx/conf.d/default.conf
RUN mkdir -p /var/cache/nginx/client_temp
USER nginx
EXPOSE 8081
CMD ["nginx","-g","daemon off;"]
