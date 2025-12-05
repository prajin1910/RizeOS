#!/bin/bash

# Job & Networking Portal - Quick Start Script
echo "🚀 Starting Job & Networking Portal..."
echo ""

# Check if Node.js is installed
if ! command -v node &> /dev/null
then
    echo "❌ Node.js is not installed. Please install Node.js first."
    echo "Visit: https://nodejs.org/"
    exit 1
fi

echo "✅ Node.js version: $(node -v)"
echo ""

# Get the script directory
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

# Backend setup
echo "📦 Setting up Backend..."
cd "$SCRIPT_DIR/backend"

if [ ! -d "node_modules" ]; then
    echo "Installing backend dependencies..."
    npm install
else
    echo "✅ Backend dependencies already installed"
fi

# Frontend setup
echo ""
echo "📦 Setting up Frontend..."
cd "$SCRIPT_DIR/frontend"

if [ ! -d "node_modules" ]; then
    echo "Installing frontend dependencies..."
    npm install
else
    echo "✅ Frontend dependencies already installed"
fi

echo ""
echo "✅ Setup complete!"
echo ""
echo "📝 Important: Update your admin wallet addresses in:"
echo "   - backend/.env"
echo "   - frontend/.env"
echo ""
echo "🎯 To start the application:"
echo ""
echo "Terminal 1 (Backend):"
echo "  cd $SCRIPT_DIR/backend && npm start"
echo ""
echo "Terminal 2 (Frontend):"
echo "  cd $SCRIPT_DIR/frontend && npm start"
echo ""
echo "🌐 Access the app at: http://localhost:3000"
echo ""
echo "📚 Read SETUP_GUIDE.md for detailed instructions"
echo ""
