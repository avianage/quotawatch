# Docker Maintenance Guide

> This guide is for **developers** maintaining and publishing the QuotaWatch image. If you're just a user trying to run QuotaWatch, see the [README](./README.md) instead.

## Overview

| Section | What it covers |
|---|---|
| **1. Local Testing** | Rebuild and verify changes before pushing |
| **2. Pushing to Docker Hub** | Tag, build, and push a new image version |
| **3. Deploying the Update** | Pull and restart on a server or other machine |

---

## 1. Local Testing
Before pushing, ensure your changes work locally by rebuilding and restarting the container:

```bash
# Rebuild and start in the background
docker-compose up -d --build
```

Access the dashboard at `http://localhost:8080` (or your configured port).

### 1.1 Security Note
A `.dockerignore` file has been added to ensure that your local `.env` and `html/config.js` (containing your private API keys) are **never** included in the built image. This ensures your image is safe to share on public registries like Docker Hub.

## 2. Pushing Updates to Docker Hub
If you want to deploy these changes to other machines or a production server via Docker Hub, follow these steps:

### A. Tag and Build the Image

```bash
docker build -t avianage/quotawatch:v1.1 -t avianage/quotawatch:latest .
```

*Note: You can also use version tags like `v1.1` instead of `latest` for better tracking.*

### B. Login (If not already logged in)
```bash
docker login
```

### C. Push to Registry
```bash
docker push avianage/quotawatch:latest
```

## 3. Deploying the Update
On your server or target machine:

```bash
# Pull the latest image
docker pull avianage/quotawatch:latest

# Restart the service (if using docker-compose)
docker-compose up -d
```

If you are running the container directly without compose:
```bash
docker stop quota-tracker
docker rm quota-tracker
docker run -d --name quota-tracker -p 8087:80 --env-file .env avianage/quotawatch:latest
```
