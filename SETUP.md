# Lost & Found System - Mahakumbh

This repository contains the full source code for the Lost & Found system, featuring a FastAPI backend and a Next.js frontend.

## Prerequisites

- **Docker & Docker Compose** (Recommended)
- OR
- **Python 3.10+**
- **Node.js 18+** & **npm**
- **MongoDB** (Running locally if not using Docker)

## Quick Start (Docker)

The easiest way to run the entire system is using Docker Compose. This will start the backend, frontend, and a MongoDB instance.

1.  **Build and Start:**
    ```bash
    docker-compose up --build
    ```

2.  **Access:**
    - Frontend: [http://localhost:3000](http://localhost:3000)
    - Backend API: [http://localhost:8000](http://localhost:8000)
    - API Docs: [http://localhost:8000/docs](http://localhost:8000/docs)

3.  **Stop:**
    ```bash
    docker-compose down
    ```

## Local Development (Manual)

If you prefer to run services individually without Docker:

### 1. Database
Ensure you have a MongoDB instance running locally on port `27017`.

### 2. Backend

1.  Navigate to the backend directory:
    ```bash
    cd backend
    ```
2.  Run the setup & start script:
    ```bash
    ./run_local.sh
    ```
    *This script creates a virtual environment, installs dependencies, and starts the server.*

    **Configuration:**
    The script creates a `.env` file with defaults. Modify it if needed:
    ```env
    MONGO_DB_URL=mongodb://localhost:27017
    MONGO_DB_NAME=loft_db
    ```

### 3. Frontend

1.  Navigate to the frontend directory:
    ```bash
    cd frontend
    ```
2.  Run the setup & start script:
    ```bash
    ./run_local.sh
    ```
    *This script installs dependencies and starts the Next.js dev server.*

## Project Structure

- `backend/`: FastAPI application (Python)
    - `api/`: API Routes
    - `core/`: Configuration & Database
    - `ml/`: Machine Learning Logic (Embeddings, Matching)
- `frontend/`: Next.js application (TypeScript/React)
- `docker-compose.yml`: Docker orchestration

## Notes
- The ML modules for Face Recognition (DeepFace) and CLIP are currently optional dependencies. To enable them, uncomment them in `backend/requirements.txt` and ensure you have the necessary system libraries installed.
