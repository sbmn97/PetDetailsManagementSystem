# Pet Details Frontend

This is the frontend React application for the Pet Details Management System.

## Features

- User Authentication (Login/Register)
- Responsive Dashboard with Pet List
- Add/Edit Pet Forms with comprehensive details
- Pet Detail View
- Delete Pet functionality
- Modern UI with responsive design
- Form validation
- Toast notifications
- Protected routes

## Getting Started

### Prerequisites

- Node.js (v14 or higher)
- npm or yarn
- Backend API running (see PetDetails_BE)

### Installation

1. Install dependencies:
```bash
npm install
```

2. Configure environment variables:
Create a `.env` file with:
```
REACT_APP_API_URL=http://localhost:5000/api
```

3. Start the development server:
```bash
npm start
```

The application will open at `http://localhost:3000`

## Available Scripts

- `npm start` - Runs the app in development mode
- `npm build` - Builds the app for production
- `npm test` - Runs the test suite
- `npm run eject` - Ejects from Create React App

## Project Structure

```
src/
├── components/          # Reusable components
│   ├── Navbar.js       # Navigation bar
│   └── PrivateRoute.js # Protected route wrapper
├── context/            # React context providers
│   └── AuthContext.js  # Authentication context
├── pages/              # Page components
│   ├── Login.js        # Login page
│   ├── Register.js     # Registration page
│   ├── Dashboard.js    # Pet list dashboard
│   ├── AddPet.js       # Add pet form
│   ├── EditPet.js      # Edit pet form
│   └── PetDetail.js    # Pet detail view
├── utils/              # Utility functions
│   └── api.js          # Axios configuration
├── App.js              # Main app component
├── App.css             # Styling
└── index.js            # Application entry point
```

## Usage

1. **Register/Login**: Create an account or login with existing credentials
2. **Dashboard**: View all your pets in a card-based layout
3. **Add Pet**: Click "Add Pet" to create a new pet with detailed information
4. **View Pet**: Click "View" to see comprehensive pet details
5. **Edit Pet**: Click "Edit" to modify pet information
6. **Delete Pet**: Click "Delete" to remove a pet (with confirmation)

## API Integration

The frontend communicates with the backend API using axios. All requests include JWT authentication tokens when the user is logged in.

## Form Validation

Forms use React Hook Form with Yup validation schema for:
- Required field validation
- Email format validation
- Password strength requirements
- Data type validation

## Responsive Design

The application is fully responsive and works on:
- Desktop computers
- Tablets
- Mobile devices

## Authentication

- JWT-based authentication
- Automatic token refresh handling
- Protected routes that redirect to login
- Persistent login state