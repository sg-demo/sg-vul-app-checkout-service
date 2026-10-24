# sg-vul-app-checkout-service

Checkout service: a service in the fictional sg-vul-app platform (Sourcegraph demo data).

- Owner: `team-orders`
- Version: 3.1.0
- Release branch: `release/3.0`

## Build

```
docker build -t checkout-service .
```

## Local development

Use `Dockerfile.dev` (or the devcontainer) for a hot-reload JVM with a debug port on 5005.
