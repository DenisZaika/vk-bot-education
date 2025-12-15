-- Создаём базу данных
CREATE DATABASE IF NOT EXISTS requests_db;
USE requests_db;

-- Таблица для хранения пользователей
CREATE TABLE requests (
    id INT AUTO_INCREMENT PRIMARY KEY,
    vk_user_id INT NOT NULL,
    payload_text VARCHAR(200),
    answer VARCHAR(200)
);

-- Добавляем тестовые записи
INSERT INTO requests(vk_user_id, payload_text, answer) VALUES 
(847714271, 'Что это за проект?', 'Это сервис ВК по доп обучению студентов!'),
(847714271, 'Сколько я могу взять проектов?', 'Ограничений по числу проектов нет!'),
(847714271, 'Какой срок сдачи проекта?', 'Условия можно узнать в карточке проекта!');

-- Создаём пользователя с caching_sha2_password (современный метод)
CREATE USER IF NOT EXISTS 'Zaika.denis'@'%' IDENTIFIED BY 'zaika_password';
GRANT ALL PRIVILEGES ON requests_db.* TO 'Zaika.denis'@'%';
FLUSH PRIVILEGES;