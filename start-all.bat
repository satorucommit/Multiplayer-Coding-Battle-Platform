@echo off
echo 🚀 Starting Multiplayer Coding Battle Platform...
echo.

echo 🐳 Starting Code Executor on port 3000...
start "Code Executor" cmd /k "cd executor && npm start"

timeout /t 2 /nobreak >nul

echo ⚡ Starting Phoenix Backend on port 4000...
start "Phoenix Backend" cmd /k "cd backend && mix phx.server"

timeout /t 3 /nobreak >nul

echo 🎨 Starting Svelte Frontend on port 5173...
start "Svelte Frontend" cmd /k "cd frontend && npm run dev"

echo.
echo ✅ All services started in separate windows!
echo.
echo 📍 Access the application at: http://localhost:5173
echo 📍 Backend API: http://localhost:4000
echo 📍 Code Executor: http://localhost:3000
echo.
echo Close the terminal windows to stop the services
pause
