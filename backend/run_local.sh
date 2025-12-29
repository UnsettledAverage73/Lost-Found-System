#!/bin/bash

# Navigate to script directory
cd "$(dirname "$0")"

echo "Setting up backend environment..."

# Check if python3 exists
if ! command -v python3 &> /dev/null; then
    echo "python3 could not be found. Please install Python 3."
    exit 1
fi

# Create virtual environment if it doesn't exist
if [ ! -d "venv" ]; then
    echo "Creating virtual environment..."
    python3 -m venv venv
fi

# Activate virtual environment
source venv/bin/activate

# Check if pip is available in venv
if ! command -v pip &> /dev/null; then
    echo "pip not found in virtual environment. Attempting to install ensurepip..."
    python3 -m ensurepip
fi

# Install dependencies
echo "Installing dependencies..."
pip install -r requirements.txt

# Create .env if it doesn't exist
if [ ! -f ".env" ]; then
    echo "Creating .env file from defaults..."
    echo "MONGO_DB_URL=mongodb://localhost:27017" > .env
    echo "MONGO_DB_NAME=loft_db" >> .env
    echo "SECRET_KEY=dev_secret_key" >> .env
fi

# Run the server
echo "Starting FastAPI server..."
uvicorn api.main:app --reload --port 8000
