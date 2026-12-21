

USE skillnest;

INSERT INTO categories (name , description)
VALUES 
('Web Development', 'Building and maintaining websites and web applications.'),
('Programming', 'Writing code to develop software, applications, and solve problems.'),
('Database', 'Storing, organizing, managing, and retrieving structured data.'),
('Designs', 'Creating visually appealing and user-friendly digital experiences.'),
('Digital Marketing', 'Promoting products and services through online marketing channels.'),
('Cybersecurity', 'Protecting systems, networks, and data from cyber threats and attacks.');

INSERT INTO courses (title, short_description, trainer, level, language, duration, price, rating, subscribers, status,
published_at , categories_id)
VALUES 
('HTML and CSS Basics', 'Learn HTML and CSS fundamentals',
 'Ahmed', 'beginner', 'fr', 10, 0, 4.5, 120, 'published', '2026-01-10', 2),

('JavaScript Complete', 'Learn JavaScript from scratch',
 'Sara', 'beginner', 'en', 20, 150, 4.8, 200, 'published', '2026-02-15', 2),

('Python for Beginners', 'Introduction to Python',
 'Mohamed', 'beginner', 'fr', 15, 0, 4.2, 180, 'published', '2026-03-01', 1),

('Advanced Python', 'Master advanced Python',
 'Youssef', 'advanced', 'en', 30, 250, 4.9, 90, 'published', '2026-04-10', 1),

('PHP and MySQL', 'Build dynamic websites',
 'Fatima', 'intermediate', 'fr', 25, 200, 4.4, 150, 'published', '2026-05-05', 2),

('SQL Fundamentals', 'Learn database queries',
 'Ahmed', 'beginner', 'ar', 12, 0, 4.1, 300, 'published', '2026-06-12', 3),

('Advanced SQL', 'Advanced database management',
 'Karim', 'advanced', 'en', 18, 180, 4.7, 80, 'published', '2026-07-20', 3),

('UI UX Design', 'Introduction to user experience',
 'Nadia', 'beginner', 'fr', 14, 120, 4.6, 110, 'published', '2026-08-01', 4),

('Photoshop Basics', 'Learn graphic design',
 'Sara', 'beginner', 'ar', 10, 0, 4.0, 210, 'published', '2026-09-15', 4),

('Digital Marketing', 'Marketing strategies online',
 'Omar', 'intermediate', 'en', 16, 160, 4.3, 130, 'published', '2026-10-01', 5),

('SEO Optimization', 'Improve website visibility',
 'Nadia', 'advanced', 'fr', 12, 100, 4.5, 70, 'published', '2026-11-05', 5),

('Entrepreneurship', 'Start your own business',
 'Karim', 'beginner', 'ar', 20, 0, 4.2, 250, 'published', '2026-12-01', 6),

('Java Advanced', 'Advanced Java programming',
 'Mohamed', 'advanced', 'en', 35, 300, 4.8, 60, 'published', '2026-02-01', 1),

('React Development', 'Build modern interfaces',
 'Youssef', 'intermediate', 'fr', 22, 220, 4.6, 95, 'published', '2026-04-20', 2),

('Database Design', 'Design relational databases',
 'Ahmed', 'intermediate', 'ar', 18, 0, 4.3, 140, 'published', '2026-06-25', 3),

('Graphic Design Advanced', 'Professional graphic design',
 'Fatima', 'advanced', 'en', 28, 270, 4.9, 55, 'published', '2026-08-15', 4),

('Social Media Marketing', 'Manage social media',
 'Omar', 'beginner', 'fr', 8, 90, 4.1, 160, 'published', '2026-09-25', 5),

('Business Management', 'Learn business management',
 'Karim', 'intermediate', 'ar', 24, 190, 4.4, 85, 'published', '2026-10-20', 6),

('Node.js Backend', 'Develop backend applications',
 'Youssef', 'intermediate', 'en', 26, 230, 4.7, 75, 'published', '2026-11-15', 2),

('Cybersecurity Basics', 'Introduction to cybersecurity',
 'Mohamed', 'beginner', 'fr', 15, 0, 4.5, 190, 'published', '2026-12-05', 1),

('Laravel Development', 'Build applications with Laravel',
 'Ahmed', 'intermediate', 'fr', 20, 180, NULL, 0, 'draft', '2026-12-15', 2),

('Machine Learning', 'Introduction to machine learning',
 'Sara', 'advanced', 'en', 32, 350, NULL, 0, 'draft', '2026-12-15', 1),

('Illustrator Masterclass', 'Learn Adobe Illustrator',
 'Nadia', 'intermediate', 'ar', 16, 140, NULL, 0, 'draft', '2026-12-15', 4),

('Content Marketing', 'Create effective content',
 'Omar', 'beginner', 'fr', 10, 100, NULL, 0, 'draft', '2026-12-15', 5),

('Financial Management', 'Manage company finances',
 'Karim', 'advanced', 'en', 25, 280, NULL, 0, 'draft', NULL, 6);

