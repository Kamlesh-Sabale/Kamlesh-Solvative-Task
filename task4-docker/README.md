# Task 4: Docker & Containerization

## Overview
Docker containerized media streaming web application.

## Components
- **Base Image**: nginx:alpine (lightweight)
- **Application**: Custom media streaming UI
- **Port**: 8888 (host) → 80 (container)

## Build & Run

### Using Docker Compose (Recommended)
```bash
cd task4-docker

# Start container
docker-compose up -d

# View logs
docker-compose logs -f

# Stop container
docker-compose down
```

### Using Docker CLI
```bash
# Build image
docker build -t media-streaming-app .

# Run container
docker run -d -p 8888:80 --name media-app media-streaming-app

# Stop container
docker stop media-app
docker rm media-app
```

## Access Application
- Local: http://localhost:8888
- Network: http://YOUR_IP:8888

## Features
- Responsive design
- Real-time statistics
- Video card grid layout
- Professional UI
