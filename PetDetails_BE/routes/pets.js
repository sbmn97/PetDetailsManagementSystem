const express = require('express');
const router = express.Router();
const { getPets, getPet, addPet, updatePet, deletePet } = require('../controllers/petController');
const { validatePet } = require('../middleware/validation');
const authenticateToken = require('../middleware/auth');

// All pet routes require authentication
router.use(authenticateToken);

// GET /api/pets - Get all pets for the authenticated user
router.get('/', getPets);

// GET /api/pets/:id - Get a specific pet
router.get('/:id', getPet);

// POST /api/pets - Add a new pet
router.post('/', validatePet, addPet);

// PUT /api/pets/:id - Update a pet
router.put('/:id', validatePet, updatePet);

// DELETE /api/pets/:id - Delete a pet
router.delete('/:id', deletePet);

module.exports = router;