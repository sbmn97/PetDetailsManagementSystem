const { body } = require('express-validator');

const validateRegister = [
  body('username')
    .isLength({ min: 3, max: 50 })
    .withMessage('Username must be between 3 and 50 characters')
    .matches(/^[a-zA-Z0-9_]+$/)
    .withMessage('Username can only contain letters, numbers, and underscores'),
  
  body('email')
    .isEmail()
    .withMessage('Please provide a valid email')
    .normalizeEmail(),
  
  body('password')
    .isLength({ min: 6 })
    .withMessage('Password must be at least 6 characters long')
    .matches(/^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)/)
    .withMessage('Password must contain at least one lowercase letter, one uppercase letter, and one number')
];

const validateLogin = [
  body('email')
    .isEmail()
    .withMessage('Please provide a valid email')
    .normalizeEmail(),
  
  body('password')
    .notEmpty()
    .withMessage('Password is required')
];

const validatePet = [
  body('name')
    .isLength({ min: 1, max: 100 })
    .withMessage('Pet name is required and must be less than 100 characters')
    .trim(),
  
  body('species')
    .isLength({ min: 1, max: 50 })
    .withMessage('Species is required and must be less than 50 characters')
    .trim(),
  
  body('breed')
    .optional()
    .isLength({ max: 100 })
    .withMessage('Breed must be less than 100 characters')
    .trim(),
  
  body('age')
    .optional()
    .isInt({ min: 0, max: 50 })
    .withMessage('Age must be a valid number between 0 and 50'),
  
  body('color')
    .optional()
    .isLength({ max: 50 })
    .withMessage('Color must be less than 50 characters')
    .trim(),
  
  body('weight')
    .optional()
    .isFloat({ min: 0 })
    .withMessage('Weight must be a valid positive number'),
  
  body('medical_history')
    .optional()
    .trim(),
  
  body('vaccination_records')
    .optional()
    .trim(),
  
  body('dietary_requirements')
    .optional()
    .trim(),
  
  body('behavioral_notes')
    .optional()
    .trim(),
  
  body('emergency_contact')
    .optional()
    .isLength({ max: 255 })
    .withMessage('Emergency contact must be less than 255 characters')
    .trim(),
  
  body('veterinarian_info')
    .optional()
    .trim()
];

module.exports = {
  validateRegister,
  validateLogin,
  validatePet
};