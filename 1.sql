-- Создание базы данных
CREATE DATABASE lika_portfolio;
USE lika_portfolio;

-- Таблица пользователя (основная информация)
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100),
    tagline VARCHAR(500),
    code_phrase VARCHAR(500),
    diagnosis_code VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Таблица фотографий
CREATE TABLE photos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    filename VARCHAR(255) NOT NULL,
    caption TEXT,
    display_order INT DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Таблица увлечений/навыков
CREATE TABLE hobbies (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    hobby_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    display_order INT DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Таблица социальных сетей
CREATE TABLE social_links (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    platform VARCHAR(50) NOT NULL,
    url VARCHAR(500) NOT NULL,
    icon_class VARCHAR(100),
    display_order INT DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Таблица цитат
CREATE TABLE quotes (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    quote_text TEXT NOT NULL,
    author VARCHAR(100),
    display_order INT DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Таблица разделов "Обо мне"
CREATE TABLE about_sections (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    section_text TEXT NOT NULL,
    display_order INT DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Вставка тестовых данных
INSERT INTO users (username, first_name, last_name, tagline, code_phrase, diagnosis_code) 
VALUES ('likallk', 'Анжелика', 'Лика', 'Nyke ēdruta zaldrīzes. Ao daor ūndegon ñuhon īlva', 'F 63.9', 'F63.9');

-- Вставка фотографий
INSERT INTO photos (user_id, filename, caption, display_order) VALUES
(1, 'pic/1.png', '♥', 1),
(1, 'pic/13.png', '♥', 8),
(1, 'pic/6.png', 'Моя кошечка', 9),
(1, 'pic/8.png', '♥', 11),
(1, 'pic/14.png', '♥', 14),
(1, 'pic/15.png', '♥', 15);

-- Вставка увлечений
INSERT INTO hobbies (user_id, hobby_name, category, display_order) VALUES
(1, 'Музыка', 'art', 1),
(1, 'Книги Агаты Кристи', 'reading', 2),
(1, 'Креативные проекты', 'creative', 3),
(1, 'Прогулки с друзьями', 'social', 4),
(1, 'Фотография', 'art', 5),
(1, 'Командная работа', 'professional', 6),
(1, 'Дизайн интерфейсов', 'professional', 7),
(1, 'Изучение языков', 'education', 8),
(1, 'Цифровое искусство', 'art', 9),
(1, 'Психология', 'education', 10),
(1, 'Путешествия', 'lifestyle', 11),
(1, 'Кино', 'entertainment', 12),
(1, 'Танцы', 'art', 13),
(1, 'Видеосъемка', 'art', 14),
(1, 'Озвучивание', 'art', 15),
(1, 'Визаж', 'beauty', 16),
(1, 'Написание текстов', 'creative', 17),
(1, 'Разработка веб-сайтов', 'professional', 18),
(1, 'Модинг', 'gaming', 19),
(1, 'Изучение истории', 'education', 20),
(1, 'Коллекционирование книг', 'hobby', 21),
(1, 'Волонтерство', 'social', 22),
(1, 'Рисование', 'art', 23);

-- Вставка социальных сетей
INSERT INTO social_links (user_id, platform, url, icon_class, display_order) VALUES
(1, 'VKontakte', 'https://vk.com/likallk', 'fab fa-vk', 1),
(1, 'Telegram', 'https://t.me/likallk', 'fab fa-telegram', 2),
(1, 'WhatsApp', 'https://wa.me/79228922947', 'fab fa-whatsapp', 3);

-- Вставка цитаты
INSERT INTO quotes (user_id, quote_text, author, display_order) VALUES
(1, 'Единственный способ делать великие дела — любить то, что ты делаешь.', 'Стив Джобс', 1);

-- Вставка разделов "Обо мне"
INSERT INTO about_sections (user_id, section_text, display_order) VALUES
(1, 'Приветствую! Меня зовут Лика. Эта страничка была создана просто по приколу.', 1),
(1, 'Я увлекаюсь созданием цифрового контента, люблю экспериментировать с дизайном и технологиями. Здесь вы найдете немного информации обо мне и моих интересах.', 2),
(1, 'Если вам интересно узнать больше - добро пожаловать в мои социальные сети, ссылки на которые вы найдете внизу страницы.', 3);

-- Создание индексов для оптимизации запросов
CREATE INDEX idx_photos_user_order ON photos(user_id, display_order);
CREATE INDEX idx_hobbies_user_order ON hobbies(user_id, display_order);
CREATE INDEX idx_social_links_user_order ON social_links(user_id, display_order);

-- Создание представлений для удобства
CREATE VIEW user_portfolio AS
SELECT 
    u.username,
    u.first_name,
    u.last_name,
    u.tagline,
    u.code_phrase,
    u.diagnosis_code,
    (SELECT COUNT(*) FROM photos p WHERE p.user_id = u.id AND p.is_active = TRUE) as photo_count,
    (SELECT COUNT(*) FROM hobbies h WHERE h.user_id = u.id AND h.is_active = TRUE) as hobby_count
FROM users u;

-- Примеры полезных запросов:

-- Получить все активные фотографии пользователя с сортировкой
SELECT filename, caption 
FROM photos 
WHERE user_id = 1 AND is_active = TRUE 
ORDER BY display_order;

-- Получить все активные увлечения пользователя
SELECT hobby_name 
FROM hobbies 
WHERE user_id = 1 AND is_active = TRUE 
ORDER BY display_order;

-- Получить информацию о пользователе и его социальных сетях
SELECT u.first_name, u.tagline, s.platform, s.url, s.icon_class
FROM users u
LEFT JOIN social_links s ON u.id = s.user_id AND s.is_active = TRUE
WHERE u.username = 'likallk'
ORDER BY s.display_order;