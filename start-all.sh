#!/bin/bash

echo "🚀 Starting Multiplayer Coding Battle Platform..."
echo ""

# Check if PostgreSQL is running (optional for this demo)
echo "📊 Note: Database is optional for this demo version"
echo ""

# Start Executor in background
echo "🐳 Starting Code Executor on port 3000..."
cd executor
npm start &
EXECUTOR_PID=$!
cd ..

sleep 2

# Start Backend in background
echo "⚡ Starting Phoenix Backend on port 4000..."
cd backend
mix phx.server &
BACKEND_PID=$!
cd ..

sleep 3

# Start Frontend
echo "🎨 Starting Svelte Frontend on port 5173..."
cd frontend
npm run dev &
FRONTEND_PID=$!
cd ..

echo ""
echo "✅ All services started!"
echo ""
echo "📍 Access the application at: http://localhost:5173"
echo "📍 Backend API: http://localhost:4000"
echo "📍 Code Executor: http://localhost:3000"
echo ""
echo "Press Ctrl+C to stop all services"

# Wait for Ctrl+C
trap "kill $EXECUTOR_PID $BACKEND_PID $FRONTEND_PID 2>/dev/null; exit" INT
wait
