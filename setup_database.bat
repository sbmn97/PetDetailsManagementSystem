@echo off
echo 🗄️  Setting up Pet Details Database...
echo.

REM Check if MySQL is accessible
mysql --version >nul 2>&1
if errorlevel 1 (
    echo ❌ MySQL is not found in PATH. Please ensure MySQL is installed and accessible.
    echo    You can also run the SQL script manually in MySQL Workbench or phpMyAdmin.
    pause
    exit /b 1
)

echo 📋 MySQL found! Setting up database...
echo ⚠️  Please enter your MySQL root password when prompted.
echo.

REM Run the database setup script
mysql -u root -p < quick_setup.sql

if errorlevel 1 (
    echo.
    echo ❌ Database setup failed. Please check your MySQL credentials and try again.
    echo    Alternative: Import 'quick_setup.sql' manually using MySQL Workbench or phpMyAdmin.
) else (
    echo.
    echo ✅ Database setup completed successfully!
    echo.
    echo 📊 Created:
    echo    - Database: pet_details_db
    echo    - Tables: users, pets, pet_details
    echo    - Sample data: 3 users, 10 pets with full details
    echo.
    echo 🔑 Test user credentials:
    echo    Username: john_doe, Password: password123
    echo    Username: jane_smith, Password: password123
    echo    Username: pet_lover123, Password: password123
    echo.
    echo 🚀 You can now start the backend and frontend servers!
)

echo.
pause