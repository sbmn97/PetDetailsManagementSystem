# 🐾 Pet Details Management System - Complete Setup Guide

## 📋 Prerequisites Setup

Before running the Pet Details project, ensure you have:

### 1. Node.js Installation
- Download and install Node.js (v14+) from [nodejs.org](https://nodejs.org/)
- Verify installation: `node --version` and `npm --version`

### 2. MySQL Installation

**Windows:**
- Download MySQL Installer from [mysql.com](https://dev.mysql.com/downloads/installer/)
- Install MySQL Server with these settings:
  - Username: `root`
  - Password: `root`
  - Port: `3306`

**Mac (using Homebrew):**
```bash
brew install mysql
brew services start mysql
mysql -u root -p
ALTER USER 'root'@'localhost' IDENTIFIED WITH mysql_native_password BY 'root';
```

**Ubuntu/Linux:**
```bash
sudo apt update
sudo apt install mysql-server
sudo mysql_secure_installation
mysql -u root -p
ALTER USER 'root'@'localhost' IDENTIFIED WITH mysql_native_password BY 'root';
```

## 🚀 Complete Project Setup

### Step 1: Database Setup
Choose one method:

**Option A - Automated (Recommended):**
```bash
# Windows
setup_database.bat

# Linux/Mac
chmod +x setup_database.sh
./setup_database.sh
```

**Option B - Manual:**
```bash
mysql -u root -p < quick_setup.sql
# Enter password: root
```

**Option C - MySQL Workbench:**
1. Open MySQL Workbench
2. Connect to your local MySQL server
3. Open `quick_setup.sql`
4. Execute the script

### Step 2: Backend Setup
```bash
cd PetDetails_BE
npm install
npm run dev
```
✅ Backend runs on `http://localhost:5000`

### Step 3: Frontend Setup
```bash
cd PetDetails_FE
npm install
npm start
```
✅ Frontend runs on `http://localhost:3000`

### Step 4: Test the Application
1. Open `http://localhost:3000`
2. Login with test credentials:
   - Username: `john_doe` / Password: `password123`
   - Username: `jane_smith` / Password: `password123`
   - Username: `pet_lover123` / Password: `password123`

## 📊 What You'll Get

### Database Structure
- **3 Users** with hashed passwords
- **10 Sample Pets** with complete profiles
- **Full Pet Details** including medical history, vaccinations, dietary needs

### Sample Pets in Database
1. **Buddy** - Golden Retriever (john_doe)
2. **Whiskers** - Persian Cat (john_doe)  
3. **Max** - German Shepherd (john_doe)
4. **Luna** - Siamese Cat (jane_smith)
5. **Charlie** - Labrador (jane_smith)
6. **Bella** - Beagle (jane_smith)
7. **Milo** - Maine Coon Cat (pet_lover123)
8. **Rocky** - Bulldog (pet_lover123)
9. **Princess** - British Shorthair (pet_lover123)
10. **Daisy** - Border Collie (john_doe)

## 🔧 Configuration Files

### Backend Environment (.env in PetDetails_BE)
```env
PORT=5000
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=root
DB_NAME=pet_details_db
JWT_SECRET=your_jwt_secret_key_here_make_it_very_secure_and_random
```

### Frontend Environment (.env in PetDetails_FE)
```env
REACT_APP_API_URL=http://localhost:5000/api
```

## 🧪 Testing Your Setup

### 1. Test Database Connection
```sql
mysql -u root -p
USE pet_details_db;
SELECT COUNT(*) FROM pets;  -- Should return 10
SELECT name, species FROM pets LIMIT 5;
```

### 2. Test Backend API
Visit: `http://localhost:5000/api/health`
Should return: `{"message": "Pet Details API is running!"}`

### 3. Test Frontend
Visit: `http://localhost:3000`
Should show login page

## 🛠️ Troubleshooting

### Common Issues & Solutions

**1. MySQL Connection Error:**
```
Error: connect ECONNREFUSED 127.0.0.1:3306
```
**Solution:** Ensure MySQL server is running and accessible

**2. Authentication Failed:**
```
Error: Access denied for user 'root'@'localhost'
```
**Solution:** Check MySQL password and update `.env` file

**3. Port Already in Use:**
```
Error: listen EADDRINUSE: address already in use :::5000
```
**Solution:** Kill process using port or change PORT in `.env`

**4. Frontend Can't Connect to Backend:**
```
Network Error
```
**Solution:** Ensure backend is running on port 5000

### Verification Commands

**Check MySQL Status:**
```bash
# Windows
net start mysql

# Mac/Linux
sudo service mysql status
brew services list | grep mysql
```

**Check Node.js/npm:**
```bash
node --version
npm --version
```

**Check Ports:**
```bash
# Check if port 5000 is in use
netstat -an | grep :5000

# Check if port 3000 is in use  
netstat -an | grep :3000
```

## 📱 Using the Application

### First-Time Login
1. Use any of the test accounts (password: `password123`)
2. Explore the dashboard with pre-loaded pets
3. Try adding a new pet
4. Edit existing pet information
5. View detailed pet profiles

### Available Features
- ✅ User registration and login
- ✅ Pet dashboard with cards
- ✅ Add new pets with comprehensive forms
- ✅ Edit pet information
- ✅ View detailed pet profiles
- ✅ Delete pets with confirmation
- ✅ Responsive design for all devices
- ✅ Form validation and error handling
- ✅ Toast notifications for user feedback

## 🔐 Security Features
- Passwords hashed with bcrypt
- JWT token authentication  
- Input validation on both frontend and backend
- SQL injection prevention
- CORS protection
- Protected routes

## 📚 API Documentation

### Authentication Endpoints
- `POST /api/auth/register` - Create new user
- `POST /api/auth/login` - User login
- `GET /api/auth/profile` - Get user profile

### Pet Management Endpoints  
- `GET /api/pets` - List user's pets
- `GET /api/pets/:id` - Get specific pet
- `POST /api/pets` - Add new pet
- `PUT /api/pets/:id` - Update pet
- `DELETE /api/pets/:id` - Delete pet

### Example API Request (Add Pet)
```javascript
POST /api/pets
Authorization: Bearer <jwt_token>
Content-Type: application/json

{
  "name": "Fluffy",
  "species": "Cat",
  "breed": "Persian",
  "age": 3,
  "color": "White",
  "weight": 4.5,
  "medical_history": "Healthy cat with regular checkups",
  "vaccination_records": "Up to date on all vaccinations",
  "dietary_requirements": "Premium cat food, twice daily",
  "behavioral_notes": "Calm and friendly",
  "emergency_contact": "555-0123",
  "veterinarian_info": "Dr. Smith, Pet Clinic"
}
```

## 🎯 Next Steps

After successful setup:
1. Customize the styling and branding
2. Add more pet fields if needed  
3. Implement photo upload for pets
4. Add pet appointment scheduling
5. Create reports and analytics
6. Deploy to production

## 📞 Support

If you encounter issues:
1. Check this troubleshooting guide
2. Verify all prerequisites are installed
3. Check console/terminal for error messages
4. Ensure all ports are available
5. Verify database credentials match configuration