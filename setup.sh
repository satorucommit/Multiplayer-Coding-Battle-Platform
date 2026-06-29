#!/bin/bash

echo "🎮 Setting up Coding Battle Platform..."
echo ""

# Check prerequisites
echo "Checking prerequisites..."

# Check Elixir
if ! command -v elixir &> /dev/null; then
    echo "❌ Elixir is not installed. Please install Elixir first."
    echo "Visit: https://elixir-lang.org/install.html"
    exit 1
fi
echo "✅ Elixir found: $(elixir --version | head -n 1)"

# Check Node.js
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install Node.js first."
    echo "Visit: https://nodejs.org/"
    exit 1
fi
echo "✅ Node.js found: $(node --version)"

# Check Docker
if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed. Please install Docker first."
    echo "Visit: https://www.docker.com/products/docker-desktop"
    exit 1
fi
echo "✅ Docker found: $(docker --version)"

echo ""
echo "📦 Installing dependencies..."
echo ""

# Backend setup
echo "Setting up backend..."
cd backend
mix local.hex --force
mix local.rebar --force
mix deps.get
echo "✅ Backend dependencies installed"
cd ..

# Frontend setup
echo "Setting up frontend..."
cd frontend
npm install
echo "✅ Frontend dependencies installed"
cd ..

# Executor setup
echo "Building Docker executor..."
cd executor
npm install
docker build -t code-executor .
echo "✅ Executor Docker image built"
cd ..

echo ""
echo "✅ Setup complete!"
echo ""
echo "🚀 To start the application:"
echo ""
echo "1. Start the executor (Terminal 1):"
echo "   cd executor && npm start"
echo ""
echo "2. Start the backend (Terminal 2):"
echo "   cd backend && mix phx.server"
echo ""
echo "3. Start the frontend (Terminal 3):"
echo "   cd frontend && npm run dev"
echo ""
echo "Then open http://localhost:5173 in your browser!"
