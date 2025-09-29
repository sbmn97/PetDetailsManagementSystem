# Pet Details Backend

This is the backend API for the Pet Details Management System built with Node.js, Express, and MySQL.

## Features

- User Authentication (Registration/Login)
- JWT-based authorization
- CRUD operations for pets
- Pet details management
- Input validation
- MySQL database integration

## API Endpoints

### Authentication
- `POST /api/auth/register` - Register a new user
- `POST /api/auth/login` - Login user
- `GET /api/auth/profile` - Get user profile (requires authentication)

### Pets Management
- `GET /api/pets` - Get all pets for authenticated user
- `GET /api/pets/:id` - Get specific pet
- `POST /api/pets` - Add new pet
- `PUT /api/pets/:id` - Update pet
- `DELETE /api/pets/:id` - Delete pet

### Health Check
- `GET /api/health` - API health check

## Setup

1. Install dependencies:
```bash
npm install
```

2. Configure environment variables:
Copy `.env` file and update the values as needed.

3. Make sure MySQL is running with the credentials specified in `.env`

4. Start the server:
```bash
npm run dev  # Development mode with nodemon
npm start    # Production mode
```

## Database Schema

### Users Table
- id (Primary Key)
- username (Unique)
- email (Unique)
- password (Hashed)
- created_at, updated_at

### Pets Table
- id (Primary Key)
- user_id (Foreign Key)
- name, species, breed, age, color, weight
- created_at, updated_at

### Pet Details Table
- id (Primary Key)
- pet_id (Foreign Key)
- medical_history, vaccination_records, dietary_requirements
- behavioral_notes, emergency_contact, veterinarian_info
- created_at, updated_at

## Usage

The API uses JWT tokens for authentication. Include the token in the Authorization header:
```
Authorization: Bearer <your_jwt_token>
```