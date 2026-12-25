-- ===== DATA =====

INSERT INTO categories (id, name, description) VALUES
    (1, 'Web Development', 'Build websites and web applications'),
    (2, 'Data',            'Databases, analysis and data science'),
    (3, 'Design',          'Interfaces, graphics and user experience'),
    (4, 'Marketing',       'Digital marketing and communication'),
    (5, 'Languages',       'Learn and practise foreign languages'),
    (6, 'Cybersecurity',   NULL);

INSERT INTO courses
    (id, title, short_description, trainer, level, language, duration, price, rating, subscribers, status, published_at, categories_id)
VALUES
    -- Web Development
    (1, 'HTML et CSS pour débuter',           'Créer ses premières pages web',              'Yassine El Amrani', 'beginner',     'fr', 12,   0.00, 4.6, 320, 'published', '2026-06-08', 1),
    (2, 'JavaScript : les bases',             'Variables, fonctions et événements',         'Yassine El Amrani', 'beginner',     'fr', 20, 199.00, 4.8, 275, 'published', '2026-06-22', 1),
    (3, 'Advanced JavaScript Patterns',       'Closures, modules and async code',           'Yassine El Amrani', 'advanced',     'en', 25, 349.00, 4.7,  98, 'published', '2026-08-17', 1),
    (4, 'React : créer une application',      'Composants, état et routes',                 'Salma Bennani',     'intermediate', 'fr', 30, 399.00, 4.5, 142, 'published', '2026-09-07', 1),
    (5, 'تعلم JavaScript من الصفر',           'أساسيات البرمجة للويب',                      'Salma Bennani',     'beginner',     'ar', 18, 150.00, 4.4, 187, 'published', '2026-10-05', 1),
    (6, 'Node.js REST APIs',                  'Design and build a REST API',                'Salma Bennani',     'intermediate', 'en', 22, 299.00, NULL, 41, 'published', '2026-12-01', 1),
    -- Data
    (7, 'SQL pour débutants',                 'Interroger une base de données MySQL',       'Karim Tazi',        'beginner',     'fr', 15,   0.00, 4.9, 410, 'published', '2026-06-15', 2),
    (8, 'Python for Data Analysis',           'Clean and explore data with pandas',         'Karim Tazi',        'intermediate', 'en', 28, 320.00, 4.6, 164, 'published', '2026-07-20', 2),
    (9, 'Machine learning appliqué',          'Entraîner et évaluer ses modèles',           'Karim Tazi',        'advanced',     'fr', 40, 590.00, 4.3,  67, 'published', '2026-09-28', 2),
    (10, 'تحليل البيانات باستخدام Excel',      'الجداول المحورية والرسوم البيانية',           'Nadia Chraibi',     'beginner',     'ar', 10, 100.00, 4.1, 133, 'published', '2026-08-03', 2),
    (11, 'Power BI : tableaux de bord',        'Construire des rapports interactifs',        'Nadia Chraibi',     'intermediate', 'fr', 16, 250.00, 4.2,  89, 'published', '2026-10-19', 2),
    -- Design
    (12, 'Figma : premiers pas',               'Maquetter une interface simple',             'Hajar Alaoui',      'beginner',     'fr',  8,   0.00, 4.5, 256, 'published', '2026-07-06', 3),
    (13, 'UX Research Methods',                'Plan and run user interviews',               'Hajar Alaoui',      'intermediate', 'en', 14, 280.00, 4.4,  72, 'published', '2026-09-14', 3),
    (14, 'Design system avancé',               'Composants, variables et documentation',     'Hajar Alaoui',      'advanced',     'fr', 18, 420.00, NULL, 23, 'published', '2026-11-23', 3),
    -- Marketing
    (15, 'Réseaux sociaux pour débuter',       'Animer une page et une communauté',          'Omar Idrissi',      'beginner',     'fr',  9, 120.00, 3.9, 148, 'published', '2026-07-13', 4),
    (16, 'SEO Fundamentals',                   'Help people find your website',              'Omar Idrissi',      'beginner',     'en', 11, 180.00, 4.0, 115, 'published', '2026-08-24', 4),
    (17, 'Vendre sur Google+',                 'Cours retiré : ce réseau social a fermé',    'Omar Idrissi',      'intermediate', 'fr',  6,  90.00, 2.1,  12, 'published', '2026-06-29', 4),
    (18, 'التسويق الرقمي المتقدم',             'الحملات الإعلانية وقياس النتائج',             'Imane Berrada',     'advanced',     'ar', 24, 380.00, 4.2,  54, 'published', '2026-10-26', 4),
    -- Languages
    (19, 'English for Beginners',              'Everyday words and simple sentences',        'Mehdi Fassi',       'beginner',     'en', 20,   0.00, 4.7, 365, 'published', '2026-06-01', 5),
    (20, 'Business English',                   'Emails, meetings and presentations',         'Mehdi Fassi',       'intermediate', 'en', 24, 220.00, 4.3, 121, 'published', '2026-09-21', 5),
    (21, 'اللغة الفرنسية للمبتدئين',           'المحادثة والقواعد الأساسية',                  'Imane Berrada',     'beginner',     'ar', 26, 160.00, 4.5, 203, 'published', '2026-11-02', 5),
    -- Cybersecurity
    (22, 'Protéger ses comptes en ligne',      'Mots de passe, hameçonnage et sauvegardes',  'Imane Berrada',     'beginner',     'fr',  5,   0.00, 4.4, 298, 'published', '2026-07-27', 6),
    (23, 'Sécurité des applications web',      'Comprendre et corriger les failles',         'Yassine El Amrani', 'advanced',     'fr', 32, 480.00, 4.6,  58, 'published', '2026-11-09', 6),
    (24, 'Network Security Essentials',        'Firewalls, VPNs and monitoring',             'Mehdi Fassi',       'intermediate', 'en', 21, 300.00, NULL, 37, 'published', '2026-12-07', 6);


INSERT INTO courses
    (id, title, short_description, trainer, level, language, duration, price, categories_id)
VALUES
    (25, 'TypeScript en pratique',             'Typer un projet JavaScript existant',        'Yassine El Amrani', 'intermediate', 'fr', 16, 260.00, 1),
    (26, 'Data Engineering Pipelines',         'Move and transform data reliably',           'Karim Tazi',        'advanced',     'en', 35, 550.00, 2),
    (27, 'مبادئ التصميم الجرافيكي',            'الألوان والخطوط والتكوين',                   'Hajar Alaoui',      'beginner',     'ar', 12, 140.00, 3),
    (28, 'Email marketing efficace',           'Écrire et mesurer ses campagnes',            'Omar Idrissi',      'intermediate', 'fr',  7, 110.00, 4);

-- ============================================================
-- V2 data
-- ============================================================

INSERT INTO users (id, name, email, password_hash, role, created_at) VALUES 
    (1, 'Admin SkillNest',      'admin@skillnest.test',       '$2y$10$ToANGVArH868fOjba6kXx.QcJDU0aZlIW3ZsbGe67eVHqEwnmAsH2', 'admin',   '2026-05-20 09:00:00'),
    (2, 'Amine Rachidi',        'amine.rachidi@example.com',  '$2y$10$7xnhxvA1HxvqJrX.oa/J9Ox9qFHt9rBgpjKeoPwhOd5C1WDHPP0Xy', 'learner', '2026-06-02 10:15:00'),
    (3, 'Sara Lahlou',          'sara.lahlou@example.com',    '$2y$10$rO7oYWfqSAJRmDJi4xHm5e28Vu3nMWDh4Cw4U350kDswHE.Xuz5du', 'learner', '2026-06-10 18:40:00'),
    (4, 'Youssef Mansouri',     'youssef.mansouri@example.com','$2y$10$tF.V4XhIilRrb4iZDUSEXuB5gjel0lZQo8dIn3G.Ydbe1rJLAAb7G', 'learner', '2026-06-18 08:05:00'),
    (5, 'Khadija Ouazzani',     'khadija.ouazzani@example.com','$2y$10$2w2l3xjQm/58QBlJzzKE4.3gGjOrK1bFR5aRlVFXA6ZhQOJ/Hj71C', 'learner', '2026-07-01 21:30:00'),
    (6, 'Anas Benjelloun',      'anas.benjelloun@example.com','$2y$10$LJzdVF27rEpiAlDaSkWDPe7HD9MeGBPWA2Qw0YPVLqScmnrg6.kaS', 'learner', '2026-08-12 14:00:00'),
    (7, 'Fatima Zahra Kettani', 'fatima.kettani@example.com', '$2y$10$q/9WlAi4kp07iPMQnASEsuigcRyZuFC0kzChHEewXEUySEMuzrNiG', 'learner', '2026-09-03 11:20:00'),
    (8, 'Reda Sqalli',          'reda.sqalli@example.com',    '$2y$10$vj6by7REMqE/Uyh2UGZDV.n8bcmfZ8OwrO/XA5jG.DO9DcMMG4Ks2', 'learner', '2026-09-25 16:45:00'),
    (9, 'Ghita Naciri',         'ghita.naciri@example.com',   '$2y$10$6HGn6FZHZA1TrIYKoCoBVe3Y5F/ryH8ZsMu6IInmtBVu6cHC7fawi', 'learner', '2026-10-07 19:10:00');


INSERT INTO lessons (course_id, title, position, duration_minutes) VALUES
    (1,  'Structure d''une page HTML',          1, 35),
    (1,  'Mettre en forme avec CSS',            2, 50),
    (1,  'Mise en page avec Flexbox',           3, 45),
    (2,  'Variables et types',                  1, 40),
    (2,  'Fonctions',                           2, 55),
    (2,  'Événements du DOM',                   3, 60),
    (7,  'SELECT et WHERE',                     1, 30),
    (7,  'Trier et limiter les résultats',      2, 25),
    (7,  'Les jointures',                       3, 50),
    (8,  'Getting started with pandas',         1, 45),
    (8,  'Cleaning messy data',                 2, 60),
    (8,  'Grouping and aggregating',            3, 55),
    (12, 'Découvrir l''interface de Figma',     1, 20),
    (12, 'Frames et auto layout',               2, 35),
    (12, 'Créer un prototype cliquable',        3, 30),
    (19, 'Greetings and introductions',         1, 25),
    (19, 'Numbers, days and dates',             2, 30),
    (19, 'Ordering food',                       3, 30),
    (17, 'Créer une page Google+',              1, 20),
    (17, 'Publier du contenu',                  2, 25);


INSERT INTO enrollments (user_id, course_id, enrolled_at, progress) VALUES
    (2, 1,  '2026-06-12', 100),
    (2, 2,  '2026-07-01',  60),
    (2, 7,  '2026-09-15',  30),
    (3, 1,  '2026-06-20',  45),
    (3, 12, '2026-07-10',  80),
    (3, 21, '2026-11-05',  10),
    (4, 7,  '2026-06-25', 100),
    (4, 8,  '2026-08-01',  20),
    (5, 19, '2026-07-03',  70),
    (6, 2,  '2026-08-14',  10),
    (6, 3,  '2026-08-20',   0),
    (6, 23, '2026-11-12',   5),
    (7, 7,  '2026-09-05',  55),
    (7, 12, '2026-09-06',   0),
    (8, 19, '2026-09-26',  90),
    (8, 20, '2026-10-01',  40),
    (9, 1,  '2026-10-08',  15),
    (9, 22, '2026-10-09', 100),
    (9, 5,  '2026-10-20',  25),
    (9, 8,  '2026-11-30',   0);

SELECT COUNT(*) AS total_categories FROM categories;
SELECT COUNT(*) AS total_courses FROM courses;
SELECT COUNT(*) AS total_users FROM users;
SELECT COUNT(*) AS total_lessons FROM lessons;
SELECT COUNT(*) AS total_enrollments FROM enrollments;