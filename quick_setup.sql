-- Quick Database Setup for Pet Details Management System
-- Run this script in MySQL to set up the database with sample data

-- Create and use database
DROP DATABASE IF EXISTS pet_details_db;
CREATE DATABASE pet_details_db;
USE pet_details_db;

-- Users table
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Pets table
CREATE TABLE pets (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    species VARCHAR(50) NOT NULL,
    breed VARCHAR(100),
    age INT,
    color VARCHAR(50),
    weight DECIMAL(5,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Pet details table
CREATE TABLE pet_details (
    id INT AUTO_INCREMENT PRIMARY KEY,
    pet_id INT NOT NULL,
    medical_history TEXT,
    vaccination_records TEXT,
    dietary_requirements TEXT,
    behavioral_notes TEXT,
    emergency_contact VARCHAR(255),
    veterinarian_info TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (pet_id) REFERENCES pets(id) ON DELETE CASCADE
);

-- Sample users (password is 'password123' hashed)
INSERT INTO users (username, email, password) VALUES
('john_doe', 'john@example.com', '$2a$10$8K1p/a0dCGOmPpPfZpOOUOC6yQNjD7/7F4ckjJYJ7Z6kM2VNhF8Ci'),
('jane_smith', 'jane@example.com', '$2a$10$8K1p/a0dCGOmPpPfZpOOUOC6yQNjD7/7F4ckjJYJ7Z6kM2VNhF8Ci'),
('pet_lover123', 'petlover@example.com', '$2a$10$8K1p/a0dCGOmPpPfZpOOUOC6yQNjD7/7F4ckjJYJ7Z6kM2VNhF8Ci');

-- 10 Sample pets
INSERT INTO pets (user_id, name, species, breed, age, color, weight) VALUES
(1, 'Buddy', 'Dog', 'Golden Retriever', 3, 'Golden', 30.50),
(1, 'Whiskers', 'Cat', 'Persian', 2, 'White', 4.20),
(1, 'Max', 'Dog', 'German Shepherd', 5, 'Black and Tan', 35.00),
(2, 'Luna', 'Cat', 'Siamese', 1, 'Cream', 3.80),
(2, 'Charlie', 'Dog', 'Labrador', 4, 'Chocolate', 28.75),
(2, 'Bella', 'Dog', 'Beagle', 6, 'Tri-color', 12.30),
(3, 'Milo', 'Cat', 'Maine Coon', 3, 'Orange', 6.50),
(3, 'Rocky', 'Dog', 'Bulldog', 2, 'Brindle', 22.10),
(3, 'Princess', 'Cat', 'British Shorthair', 4, 'Gray', 5.20),
(1, 'Daisy', 'Dog', 'Border Collie', 2, 'Black and White', 18.90);

-- Pet details for all pets
INSERT INTO pet_details (pet_id, medical_history, vaccination_records, dietary_requirements, behavioral_notes, emergency_contact, veterinarian_info) VALUES
(1, 'Healthy golden retriever, regular checkups', 'Rabies, DHPP current', 'Grain-free, fish protein', 'Friendly, loves water', 'Emergency: 555-0123', 'Dr. Roberts, Sunny Valley Vet'),
(2, 'Indoor cat, spayed, good health', 'FVRCP, Rabies current', 'Indoor formula, wet food', 'Calm, likes brushing', 'Emergency: 555-0123', 'Dr. Chen, Paws & Claws'),
(3, 'Hip dysplasia, managed well', 'All vaccines current', 'Joint support food', 'Protective, well-trained', 'Emergency: 555-0567', 'Dr. Park, Mountain View Clinic'),
(4, 'Young healthy kitten', 'Kitten series complete', 'Transitioning to adult food', 'Playful, vocal Siamese', 'Emergency: 555-0678', 'Dr. Rodriguez, Westside Vet'),
(5, 'Excellent health, very active', 'All vaccines current', 'High protein active formula', 'High energy, loves swimming', 'Emergency: 555-0789', 'Dr. Kim, Riverside Hospital'),
(6, 'Senior with mild arthritis', 'Senior vaccine protocol', 'Senior formula with joint support', 'Gentle, calm temperament', 'Emergency: 555-0890', 'Dr. Mitchell, Golden Years Care'),
(7, 'Large healthy Maine Coon', 'Indoor/outdoor vaccines', 'Large breed formula', 'Independent, good hunter', 'Emergency: 555-0901', 'Dr. Gonzalez, Country Clinic'),
(8, 'Healthy bulldog, weight monitored', 'All vaccines current', 'Weight management formula', 'Calm, friendly, stubborn', 'Emergency: 555-0012', 'Dr. Wong, Urban Pet Clinic'),
(9, 'Healthy indoor cat', 'Indoor cat vaccines', 'Premium adult cat food', 'Reserved, clean, quiet', 'Emergency: 555-0123', 'Dr. Taylor, Feline Health Center'),
(10, 'High energy working dog', 'Working dog protocol', 'High performance food', 'Intelligent, needs stimulation', 'Emergency: 555-0567', 'Dr. Adams, Active Dog Vet');

-- Show results
SELECT 'Setup Complete!' as Status;
SELECT COUNT(*) as Users FROM users;
SELECT COUNT(*) as Pets FROM pets;
SELECT p.name, p.species, p.breed, u.username as Owner FROM pets p JOIN users u ON p.user_id = u.id;