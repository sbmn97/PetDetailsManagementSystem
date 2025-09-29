#!/bin/bash

# GitHub Push Script for Pet Details Management System
# Run this AFTER creating the repository on GitHub

echo "🚀 Pushing Pet Details Management System to GitHub..."
echo "⚠️  Make sure you've created the repository 'PetDetailsManagementSystem' on GitHub first!"
echo

# Navigate to project directory
cd /t/M16

# Push main branch first
echo "📤 Pushing main branch..."
git push -u origin main

if [ $? -eq 0 ]; then
    echo "✅ Main branch pushed successfully!"
    
    # Push backend-specific branch
    echo "📤 Pushing petdetails-backend branch..."
    git checkout petdetails-backend
    git push -u origin petdetails-backend
    
    if [ $? -eq 0 ]; then
        echo "✅ Backend branch pushed successfully!"
        echo
        echo "🎉 Repository successfully created on GitHub!"
        echo "🔗 View your repository at: https://github.com/sbmn97/PetDetailsManagementSystem"
        echo
        echo "📊 Repository Contents:"
        echo "   • Complete Backend (Node.js/Express API)"
        echo "   • Complete Frontend (React Application)"
        echo "   • MySQL Database Setup with 10 dummy pets"
        echo "   • Documentation and setup scripts"
        echo "   • 2 branches: main and petdetails-backend"
    else
        echo "❌ Failed to push petdetails-backend branch"
    fi
else
    echo "❌ Failed to push main branch"
    echo "💡 Make sure the repository exists on GitHub!"
fi