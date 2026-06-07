# 🐳 Containerized Application Deployment with Docker

![Docker](https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white)
![Docker Compose](https://img.shields.io/badge/Docker%20Compose-2496ED?style=for-the-badge&logo=docker&logoColor=white)
![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Linux](https://img.shields.io/badge/Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black)

## 📌 Project Overview

A production-ready **multi-container application** built using Docker and Docker Compose. This project simulates a real-world microservices environment with a web app, database, and monitoring tool — all running as isolated containers.

---

## 🏗️ Architecture

```
┌─────────────────────────────────────────┐
│           Docker Network                │
│                                         │
│  ┌──────────┐    ┌──────────────────┐  │
│  │  Nginx   │───▶│   Flask App      │  │
│  │ (Port 80)│    │   (Port 5000)    │  │
│  └──────────┘    └────────┬─────────┘  │
│                           │             │
│                  ┌────────▼─────────┐  │
│                  │   PostgreSQL DB  │  │
│                  │   (Port 5432)    │  │
│                  └──────────────────┘  │
│                                         │
│  ┌──────────────────────────────────┐  │
│  │   Portainer (Port 9000)          │  │
│  │   Container Management UI        │  │
│  └──────────────────────────────────┘  │
└─────────────────────────────────────────┘
```

---

## ✨ Features

- ✅ Multi-container setup with Docker Compose
- ✅ Nginx reverse proxy for load balancing
- ✅ PostgreSQL database with persistent volumes
- ✅ Environment variable management
- ✅ Container health checks
- ✅ Portainer for container monitoring UI
- ✅ Automated restart policies
- ✅ Isolated Docker networking

---

## 🛠️ Tech Stack

| Category | Tools |
|---|---|
| Containerization | Docker, Docker Compose |
| Web Server | Nginx (Reverse Proxy) |
| Application | Python, Flask |
| Database | PostgreSQL |
| Monitoring | Portainer |
| OS | Linux (Ubuntu) |

---

## 📁 Project Structure

```
containerized-app/
│
├── docker-compose.yml         # Multi-container orchestration
├── Dockerfile                 # App container definition
├── nginx/
│   └── nginx.conf             # Nginx reverse proxy config
├── app/
│   ├── app.py                 # Flask web application
│   ├── requirements.txt       # Python dependencies
│   └── templates/
│       └── index.html         # Frontend template
├── db/
│   └── init.sql               # Database initialization script
├── .env.example               # Environment variables template
└── README.md
```

---

## 🚀 Getting Started

### Prerequisites
- Docker installed ([Install Docker](https://docs.docker.com/get-docker/))
- Docker Compose installed
- Git installed

### Run the Project

```bash
# 1. Clone the repository
git clone https://github.com/123-lucifer-123/containerized-app.git
cd containerized-app

# 2. Copy environment variables
cp .env.example .env

# 3. Start all containers
docker-compose up -d

# 4. Check running containers
docker-compose ps

# 5. View logs
docker-compose logs -f app
```

### Access the Application

| Service | URL |
|---|---|
| Web App | http://localhost |
| Direct App | http://localhost:5000 |
| Portainer UI | http://localhost:9000 |

---

## 🔧 Useful Commands

```bash
# Stop all containers
docker-compose down

# Rebuild containers
docker-compose up -d --build

# View container logs
docker-compose logs -f

# Scale app containers
docker-compose up -d --scale app=3

# Execute command inside container
docker exec -it myapp bash

# Check container health
docker inspect --format='{{.State.Health.Status}}' myapp
```

---

## 🌍 Environment Variables

Copy `.env.example` to `.env` and update values:

```env
FLASK_ENV=production
DATABASE_URL=postgresql://user:password@db:5432/mydb
POSTGRES_USER=user
POSTGRES_PASSWORD=password
POSTGRES_DB=mydb
SECRET_KEY=your-secret-key
```

---

## 👤 Author

**Nayan Nayak**
- LinkedIn: [linkedin.com/in/nayan-nayak-236803358](https://www.linkedin.com/in/nayan-nayak-236803358)
- GitHub: [github.com/123-lucifer-123](https://github.com/123-lucifer-123)
- Email: nayannayak2002@gmail.com
