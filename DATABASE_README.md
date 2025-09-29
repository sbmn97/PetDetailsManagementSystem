# Pet Details Database Setup

This directory contains SQL scripts and setup utilities for the Pet Details Management System database.

## 📁 Files Overview

- **`database_setup.sql`** - Complete database setup with detailed sample data
- **`quick_setup.sql`** - Streamlined setup script for quick deployment
- **`setup_database.bat`** - Windows batch script for automated setup
- **`setup_database.sh`** - Linux/Mac bash script for automated setup

## 🗄️ Database Schema

### Tables Created

#### 1. **users** table
```sql
- id (INT, Primary Key, Auto Increment)
- username (VARCHAR(50), Unique, Not Null)
- email (VARCHAR(100), Unique, Not Null)
- password (VARCHAR(255), Not Null) -- Hashed with bcrypt
- created_at (TIMESTAMP, Default: Current)
- updated_at (TIMESTAMP, Auto-update)
```

#### 2. **pets** table
```sql
- id (INT, Primary Key, Auto Increment)
- user_id (INT, Foreign Key -> users.id)
- name (VARCHAR(100), Not Null)
- species (VARCHAR(50), Not Null)
- breed (VARCHAR(100))
- age (INT)
- color (VARCHAR(50))
- weight (DECIMAL(5,2))
- created_at (TIMESTAMP, Default: Current)
- updated_at (TIMESTAMP, Auto-update)
```

#### 3. **pet_details** table
```sql
- id (INT, Primary Key, Auto Increment)
- pet_id (INT, Foreign Key -> pets.id)
- medical_history (TEXT)
- vaccination_records (TEXT)
- dietary_requirements (TEXT)
- behavioral_notes (TEXT)
- emergency_contact (VARCHAR(255))
- veterinarian_info (TEXT)
- created_at (TIMESTAMP, Default: Current)
- updated_at (TIMESTAMP, Auto-update)
```

## 🚀 Quick Setup

### Automated Setup (Recommended)

**Windows:**
```batch
setup_database.bat
```

**Linux/Mac:**
```bash
chmod +x setup_database.sh
./setup_database.sh
```

### Manual Setup

1. Open MySQL command line or MySQL Workbench
2. Run the script:
```sql
mysql -u root -p < quick_setup.sql
```

Or copy and paste the contents of `quick_setup.sql` into your MySQL client.

## 📊 Sample Data Included

### 3 Test Users
- **john_doe** (john@example.com)
- **jane_smith** (jane@example.com)  
- **pet_lover123** (petlover@example.com)

**Password for all users:** `password123`

### 10 Sample Pets

| ID | Name | Species | Breed | Age | Owner |
|----|------|---------|-------|-----|-------|
| 1 | Buddy | Dog | Golden Retriever | 3 | john_doe |
| 2 | Whiskers | Cat | Persian | 2 | john_doe |
| 3 | Max | Dog | German Shepherd | 5 | john_doe |
| 4 | Luna | Cat | Siamese | 1 | jane_smith |
| 5 | Charlie | Dog | Labrador | 4 | jane_smith |
| 6 | Bella | Dog | Beagle | 6 | jane_smith |
| 7 | Milo | Cat | Maine Coon | 3 | pet_lover123 |
| 8 | Rocky | Dog | Bulldog | 2 | pet_lover123 |
| 9 | Princess | Cat | British Shorthair | 4 | pet_lover123 |
| 10 | Daisy | Dog | Border Collie | 2 | john_doe |

Each pet includes comprehensive details:
- Medical history
- Vaccination records
- Dietary requirements
- Behavioral notes
- Emergency contacts
- Veterinarian information

## 🔧 Configuration Requirements

### MySQL Settings
- **Host:** localhost
- **Username:** root
- **Password:** root (or your MySQL root password)
- **Database:** pet_details_db

### Application Environment
Make sure your backend `.env` file matches these settings:
```env
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=root
DB_NAME=pet_details_db
```

## 🧪 Testing the Setup

After running the setup, you can verify the installation:

```sql
USE pet_details_db;
SELECT COUNT(*) FROM users;     -- Should return 3
SELECT COUNT(*) FROM pets;      -- Should return 10
SELECT COUNT(*) FROM pet_details; -- Should return 10
```

## 🔐 Security Notes

- Sample passwords are hashed using bcrypt with 10 rounds
- Foreign key constraints ensure data integrity
- CASCADE DELETE removes related records when parent is deleted

## 🛠️ Troubleshooting

### Common Issues

1. **MySQL not found:**
   - Ensure MySQL is installed and in your system PATH
   - Alternative: Use MySQL Workbench or phpMyAdmin to import the SQL file

2. **Access denied:**
   - Check your MySQL root password
   - Verify MySQL server is running

3. **Database already exists:**
   - The script will drop and recreate the database
   - Backup existing data if needed before running

### Manual Verification

Connect to MySQL and run:
```sql
SHOW DATABASES;
USE pet_details_db;
SHOW TABLES;
SELECT * FROM pets LIMIT 5;
```

## 📞 Support

If you encounter issues:
1. Check MySQL server status
2. Verify credentials in backend `.env` file
3. Run the SQL script manually in MySQL Workbench
4. Check MySQL error logs for detailed error messages