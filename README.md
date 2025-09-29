# Pet Details Management System

A comprehensive full-stack web application for managing pet information with user authentication and CRUD operations.

## 🌟 Features

### Backend (Node.js/Express)
- **User Authentication**: JWT-based registration and login
- **Pet Management**: Complete CRUD operations for pets
- **Database Integration**: MySQL with automated schema creation
- **Validation**: Input validation and sanitization
- **Security**: Password hashing, JWT tokens, CORS protection

### Frontend (React)
- **Modern UI**: Responsive design with clean interface
- **Authentication**: Login/Register with form validation
- **Pet Dashboard**: Card-based pet listing with actions
- **Pet Forms**: Comprehensive add/edit forms
- **Pet Details**: Detailed view with all information
- **Toast Notifications**: User feedback for all actions

### Database Schema
- **Users**: Authentication and profile management
- **Pets**: Basic pet information (name, species, breed, etc.)
- **Pet Details**: Extended information (medical, dietary, behavioral)

## 🏗️ Project Structure

```
M16/
├── PetDetails_BE/          # Backend API
│   ├── config/             # Database configuration
│   ├── controllers/        # Route handlers
│   ├── middleware/         # Authentication & validation
│   ├── routes/            # API endpoints
│   ├── server.js          # Main server file
│   └── package.json       # Backend dependencies
│
├── PetDetails_FE/          # Frontend React App
│   ├── public/            # Static assets
│   ├── src/               # Source code
│   │   ├── components/    # Reusable components
│   │   ├── context/       # React context
│   │   ├── pages/         # Page components
│   │   ├── utils/         # Utilities
│   │   └── App.js         # Main app component
│   └── package.json       # Frontend dependencies
│
├── setup.sh              # Linux/Mac setup script
├── setup.bat             # Windows setup script
└── README.md             # This file
```

## 🚀 Quick Start

### Prerequisites
- Node.js (v14 or higher)
- MySQL Server
- npm or yarn

### Option 1: Automated Setup

**Windows:**
```bash
setup.bat
```

**Linux/Mac:**
```bash
chmod +x setup.sh
./setup.sh
```

### Option 2: Manual Setup

**1. Setup Backend:**
```bash
cd PetDetails_BE
npm install
# Configure .env file with your MySQL credentials
npm run dev
```

**2. Setup Frontend:**
```bash
cd PetDetails_FE
npm install
npm start
```

**3. Database Configuration:**
- MySQL Server running
- User: `root`
- Password: `root`
- Database: `pet_details_db` (auto-created)

## 📋 API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - User login
- `GET /api/auth/profile` - Get user profile

### Pet Management
- `GET /api/pets` - Get all user's pets
- `GET /api/pets/:id` - Get specific pet
- `POST /api/pets` - Add new pet
- `PUT /api/pets/:id` - Update pet
- `DELETE /api/pets/:id` - Delete pet

### Health Check
- `GET /api/health` - API health status

## 🛠️ Technology Stack

### Backend
- **Runtime**: Node.js
- **Framework**: Express.js
- **Database**: MySQL
- **Authentication**: JWT
- **Validation**: express-validator
- **Security**: bcryptjs, cors

### Frontend
- **Framework**: React 18
- **Routing**: React Router DOM
- **Forms**: React Hook Form + Yup validation
- **HTTP Client**: Axios
- **Notifications**: React Hot Toast
- **Icons**: Lucide React
- **Styling**: Custom CSS with utility classes

## 🔧 Environment Variables

### Backend (.env)
```
PORT=5000
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=root
DB_NAME=pet_details_db
JWT_SECRET=your_secret_key_here
```

### Frontend (.env)
```
REACT_APP_API_URL=http://localhost:5000/api
```

## 📱 Usage

1. **Register**: Create a new account with username, email, and password
2. **Login**: Sign in with your credentials
3. **Dashboard**: View all your pets in an organized grid
4. **Add Pet**: Create detailed pet profiles with medical information
5. **View Pet**: See comprehensive pet details
6. **Edit Pet**: Update pet information
7. **Delete Pet**: Remove pets with confirmation

## 🔐 Security Features

- Password hashing with bcrypt
- JWT token authentication
- Input validation and sanitization
- CORS protection
- SQL injection prevention with prepared statements
- XSS protection

## 📊 Database Schema

### Users Table
- `id` (Primary Key)
- `username` (Unique)
- `email` (Unique)
- `password` (Hashed)
- `created_at`, `updated_at`

### Pets Table
- `id` (Primary Key)
- `user_id` (Foreign Key)
- `name`, `species`, `breed`
- `age`, `color`, `weight`
- `created_at`, `updated_at`

### Pet Details Table
- `id` (Primary Key)
- `pet_id` (Foreign Key)
- `medical_history`
- `vaccination_records`
- `dietary_requirements`
- `behavioral_notes`
- `emergency_contact`
- `veterinarian_info`
- `created_at`, `updated_at`

## 🚦 Getting Started

1. Clone or download the project
2. Run the setup script for your OS
3. Configure MySQL with the provided credentials
4. Access the application at `http://localhost:3000`

## 📝 Development

- Backend runs on `http://localhost:5000`
- Frontend runs on `http://localhost:3000`
- Database auto-creates tables on first run
- Hot reload enabled for both frontend and backend

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Open a Pull Request

## 📄 License

This project is open source and available under the MIT License.