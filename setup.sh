#!/bin/bash

# Pet Details Project Setup Script

echo "🚀 Setting up Pet Details Project..."

# Setup Backend
echo "📦 Setting up Backend..."
cd PetDetails_BE
echo "Installing backend dependencies..."
npm install

echo "✅ Backend setup complete!"

# Setup Frontend  
echo "📦 Setting up Frontend..."
cd ../PetDetails_FE
echo "Installing frontend dependencies..."
npm install

echo "✅ Frontend setup complete!"

echo "🎉 Project setup completed!"
echo ""
echo "📋 Next Steps:"
echo "1. Make sure MySQL is running with the credentials in PetDetails_BE/.env"
echo "2. Start the backend: cd PetDetails_BE && npm run dev"
echo "3. Start the frontend: cd PetDetails_FE && npm start"
echo "4. Open http://localhost:3000 in your browser"