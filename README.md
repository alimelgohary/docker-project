\# Task Manager: Production-Ready Docker Stack

This repository contains a full-stack Task Manager application deployed using a robust, production-ready Docker infrastructure. The project demonstrates advanced Docker concepts including multi-stage builds, load balancing with Nginx, health checks, and secure environment management. 



---

\## 🏗️ Architecture Overiew

The system is built using a microservices approach to ensure scalability and reliability: 

\* \*\*Nginx\*\*: Acts as an upstream load balancer (least\_conn) and handles SSL termination and HTTP-to-HTTPS redirection. 



\* \*\*Flask (x2)\*\*: Two identical Python backend services (`flask1` and `flask2`) running Gunicorn. 



\* \*\*PostgreSQL 16\*\*: The primary relational database for task storage. 



\* \*\*Redis 7\*\*: Used for caching and application state. 



---

\## 🛠️ Key Docker Features

\* \*\*Multi-Stage Builds\*\*: The `Dockerfile` uses a builder stage to compile dependencies, reducing the final image size from ~1GB to approximately 120MB. 



\* \*\*Security\*\*:

\* Applications run as a \*\*non-root user\*\* within containers. 

\* Secrets are managed via `.env` files and are never hardcoded. 

\* SSL/TLS (v1.2/1.3) is enforced for all traffic. 

\* \*\*Resiliency\*\*: Each service includes a `HEALTHCHECK` (using `wget`, `pg\_isready`, or `redis-cli`) to ensure `docker-compose` only marks services as ready when they are fully functional. 



---

\## 🚀 Getting Started

\### 1. Prerequisites

Ensure you have Docker and Docker Compose installed.

\### 2. Setup SSL

Before starting the containers, you must generate the self-signed certificates: 

```bash

cd ssl

bash generate\_ssl.sh

cd ..

```

\### 3. Environment Configuration

Fill in your database credentials and secrets in the provided `.env` file template. \*\*Do not commit this file to version control.\*\* 

\### 4. Deployment

Build and launch the stack in detached mode: 

```bash

docker compose up -d --build

```

---

\## 📋 API Endpoints

Once running at `https://localhost`, the following endpoints are available: 



| Method | Endpoint | Description |

| --- | --- | --- |

| `GET` | `/` | Main Frontend (served via Nginx/Flask) |

| `GET` | `/api/health` | Health check (reports DB and Redis status) |

| `GET` | `/api/tasks` | List all tasks |

| `POST` | `/api/tasks` | Create a new task |

| `PATCH` | `/api/tasks/<id>/done` | Mark a specific task as completed |



---

\## 🔍 Troubleshooting

\* \*\*Services Unhealthy?\*\* Check the logs: `docker compose logs -f` 



\* \*\*502 Bad Gateway?\*\* Ensure the Flask containers are running and Nginx can resolve `flask1` and `flask2`. 



\* \*\*Database Issues?\*\* Verify `init.sql` was processed by checking the volume path in your compose file. 



