#!/bin/bash

# Navigate to script directory
cd "$(dirname "$0")"

echo "Setting up frontend environment..."

# Check if npm exists
if ! command -v npm &> /dev/null; then
    echo "npm could not be found. Please install Node.js."
    exit 1
fi

# Install dependencies
echo "Installing dependencies..."
npm install

# Run the dev server
echo "Starting Next.js development server..."
npm run dev
