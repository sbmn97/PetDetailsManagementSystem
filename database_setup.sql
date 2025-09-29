-- Pet Details Management System Database Setup
-- This script creates the database, tables, and inserts sample data

-- Create database
DROP DATABASE IF EXISTS pet_details_db;
CREATE DATABASE pet_details_db;
USE pet_details_db;

-- Create users table
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Create pets table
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

-- Create pet_details table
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

-- Insert dummy users
-- Note: Password is 'password123' hashed with bcrypt (10 rounds)
INSERT INTO users (username, email, password) VALUES
('john_doe', 'john@example.com', '$2a$10$8K1p/a0dCGOmPpPfZpOOUOC6yQNjD7/7F4ckjJYJ7Z6kM2VNhF8Ci'),
('jane_smith', 'jane@example.com', '$2a$10$8K1p/a0dCGOmPpPfZpOOUOC6yQNjD7/7F4ckjJYJ7Z6kM2VNhF8Ci'),
('pet_lover123', 'petlover@example.com', '$2a$10$8K1p/a0dCGOmPpPfZpOOUOC6yQNjD7/7F4ckjJYJ7Z6kM2VNhF8Ci');

-- Insert dummy pets data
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

-- Insert detailed information for pets
INSERT INTO pet_details (pet_id, medical_history, vaccination_records, dietary_requirements, behavioral_notes, emergency_contact, veterinarian_info) VALUES
(1, 
    'No major health issues. Regular check-ups show good health. Had minor ear infection in 2023 which was treated successfully.',
    'Annual vaccinations up to date: Rabies (2024-03-15), DHPP (2024-03-15), Bordetella (2024-06-10). Next due: March 2025.',
    'High-quality dry food, 2 cups daily. Allergic to chicken - uses fish-based protein. Requires grain-free diet.',
    'Very friendly and social. Gets along well with children and other dogs. Loves to fetch and swim. Can be anxious during thunderstorms.',
    'Sarah Johnson - 555-0123 (neighbor), Mike Wilson - 555-0456 (brother)',
    'Dr. Emily Roberts, Sunny Valley Veterinary Clinic, 123 Main St, Phone: 555-0789, Email: eroberts@sunnyvalleyvet.com'
),
(2,
    'Indoor cat with no significant health issues. Spayed in 2022. Regular dental cleanings.',
    'Up to date on all indoor cat vaccinations: FVRCP (2024-02-20), Rabies (2024-02-20). Next due: February 2025.',
    'Premium indoor cat formula, wet food twice daily. Prefers salmon flavor. Gets treats sparingly due to weight management.',
    'Calm and gentle temperament. Enjoys being brushed daily due to long coat. Hides when strangers visit. Very clean and uses litter box consistently.',
    'Sarah Johnson - 555-0123 (neighbor), Pet Emergency Hotline - 555-PETS',
    'Dr. Michael Chen, Paws & Claws Animal Hospital, 456 Oak Ave, Phone: 555-0234, After hours: 555-0235'
),
(3,
    'Hip dysplasia diagnosed in 2023, managed with supplements and controlled exercise. Otherwise healthy.',
    'Current on vaccinations: Rabies (2024-01-10), DHPP (2024-01-10), Lyme disease (2024-04-15). Bordetella due next month.',
    'Joint support formula dry food, 3 cups daily split into 2 meals. Takes glucosamine supplements daily.',
    'Well-trained guard dog, loyal and protective of family. Good with children he knows. Requires daily exercise but limited running due to hip condition.',
    'Jennifer Davis - 555-0567 (sister), Tom Miller - 555-0890 (dog trainer)',
    'Dr. Lisa Park, Mountain View Animal Clinic, 789 Pine St, Phone: 555-0345, Emergency: 555-0346'
),
(4,
    'Young healthy cat. Spayed at 6 months. No health concerns to date.',
    'Kitten vaccination series completed: FVRCP series (2024-05-01, 2024-05-22, 2024-06-12), Rabies (2024-06-12).',
    'Kitten formula transitioning to adult food. Wet food twice daily, small portions. Loves tuna treats.',
    'Playful and curious. Very vocal - typical Siamese trait. Loves to climb and needs tall cat trees. Gets along with other cats.',
    'Mark Thompson - 555-0678 (roommate), Animal Emergency Center - 555-0911',
    'Dr. Anna Rodriguez, Westside Veterinary Services, 321 Cedar Rd, Phone: 555-0456, Text: 555-0457'
),
(5,
    'Excellent health record. Had routine surgery for torn ACL in 2023, fully recovered.',
    'All vaccinations current: Rabies (2024-03-01), DHPP (2024-03-01), Bordetella (2024-06-01), Leptospirosis (2024-03-01).',
    'Active dog formula, 2.5 cups daily. High protein diet due to active lifestyle. Supplement with fish oil for coat.',
    'High energy, needs 2+ hours exercise daily. Excellent swimmer, loves retrieving. Well-socialized with dogs and people.',
    'Lisa Chen - 555-0789 (dog walker), Emergency Vet - 555-0Emergency',
    'Dr. Robert Kim, Riverside Animal Hospital, 654 River Rd, Phone: 555-0567, Website: riversideanimalhospital.com'
),
(6,
    'Senior dog with mild arthritis. Regular blood work shows kidney and liver function normal for age.',
    'Senior vaccination protocol: Rabies (2024-02-15), DHPP (2024-02-15). Reduced vaccine schedule due to age.',
    'Senior formula with joint support. 1.5 cups daily split into 2 meals. Low sodium treats only.',
    'Gentle and calm, perfect for families. Slower on walks but still enjoys them. Prefers warm, soft bedding.',
    'Nancy Williams - 555-0890 (neighbor), Dr. Johnson (backup vet) - 555-0234',
    'Dr. Sarah Mitchell, Golden Years Pet Care, 987 Elm St, Phone: 555-0678, Specializes in senior pet care'
),
(7,
    'Large breed cat with no health issues. Neutered. Regular grooming needed due to long coat.',
    'Indoor/outdoor cat vaccines: FVRCP (2024-01-20), Rabies (2024-01-20), FeLV (2024-01-20). Due January 2025.',
    'Large breed cat food, 1 cup dry plus wet food evening meal. Hairball prevention formula.',
    'Independent but affectionate. Excellent hunter, keeps property rodent-free. Gentle giant with children.',
    'David Park - 555-0901 (pet sitter), 24/7 Emergency Vet - 555-0911',
    'Dr. Maria Gonzalez, Country Animal Clinic, 147 Country Rd, Phone: 555-0789, Farm calls available'
),
(8,
    'Brachycephalic breed - monitored for breathing issues. No problems to date. Regular weight checks.',
    'Up to date: Rabies (2024-04-01), DHPP (2024-04-01), Bordetella (2024-07-01). Kennel cough prevention important.',
    'Weight management formula, 1.5 cups daily. Must avoid overheating - no exercise in hot weather.',
    'Calm and friendly, loves people. Can be stubborn during training. Snores loudly. Needs air conditioning in summer.',
    'Alex Rivera - 555-0012 (dog walker), Emergency Clinic - 555-0911',
    'Dr. Kevin Wong, Urban Pet Clinic, 258 City Ave, Phone: 555-0890, Specializes in brachycephalic breeds'
),
(9,
    'Indoor cat, spayed. Dental cleaning performed in 2023. Overall excellent health.',
    'Indoor cat protocol: FVRCP (2024-03-10), Rabies (2024-03-10). Annual wellness exam upcoming.',
    'Premium adult cat food, wet food preferred. 3/4 cup dry plus 1 can wet daily. Limited treats.',
    'Reserved personality, takes time to warm up to new people. Very clean, fastidious groomer. Prefers quiet environments.',
    'Susan Lee - 555-0123 (friend), Poison Control - 555-0HELP',
    'Dr. James Taylor, Feline Health Center, 369 Maple Dr, Phone: 555-0456, Cats only practice'
),
(10,
    'High-energy working breed. No health issues. Regular exercise essential for mental and physical health.',
    'Working dog vaccine protocol: Rabies (2024-05-01), DHPP (2024-05-01), Bordetella (2024-05-01), Lyme (2024-05-01).',
    'High-performance dog food, 2.5 cups daily. Active formula with higher protein. Supplement with training treats.',
    'Extremely intelligent and trainable. Needs mental stimulation and job to do. Excellent with children, protective of family.',
    'Training Center - 555-0567, Michelle Garcia (trainer) - 555-0234',
    'Dr. Patricia Adams, Active Dog Veterinary, 741 Sports Dr, Phone: 555-0345, Sports medicine specialist'
);

-- Display summary information
SELECT 'Database Setup Complete!' as Status;
SELECT COUNT(*) as 'Total Users' FROM users;
SELECT COUNT(*) as 'Total Pets' FROM pets;
SELECT COUNT(*) as 'Pets with Details' FROM pet_details;

-- Show sample data
SELECT 'Sample Users:' as Info;
SELECT id, username, email, created_at FROM users;

SELECT 'Sample Pets:' as Info;
SELECT p.id, p.name, p.species, p.breed, p.age, u.username as owner 
FROM pets p 
JOIN users u ON p.user_id = u.id 
ORDER BY p.id;