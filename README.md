# VK Education Bot - Чат-бот для образовательных проектов VK

Бот для ответов на вопросы о проектах VK Education с использованием YandexGPT и сохранением истории в MySQL.

## О проекте

Этот проект разработан в рамках дисциплины "Инструменты DevOps" и представляет собой:
- **Чат-бот** для сообщества VK Education
- **Интеграция** с YandexGPT для умных ответов
- **Автоматическое** сохранение всех диалогов в MySQL
- **Полностью** контейнеризированное приложение на Docker

## Быстрый старт

### Предварительные требования
- Docker и Docker Compose
- Аккаунт ВКонтакте с созданным сообществом
- Аккаунт в Yandex Cloud с доступом к YandexGPT

### 1. Получение исходного кода
```bash
git clone https://github.com/ваш-логин/vk-bot-education.git
cd vk-bot-education
```

## Где брать Docker образы

Образы **НЕ нужно** скачивать отдельно! Они автоматически соберутся из Dockerfiles

### Для Python приложения: 

- Иточник образа: ./python_app_dz/Dockerfile → python:3.12-slim
- Скачается с Docker Hub и установятся зависимости

### Для MySQL базы данных: 

- Иточник образа: ./mysql_dz_zaila/Dockerfile → mysql:latest
- Скачается с Docker Hub и установятся зависимости

## 2. Предварительная настройка

1) Необходимо получить токены:

- VK Access Token 
- VK Confirmation Token
- Yandex Folder ID
- Yandex IAM Token

2) Получить id папки YandexCloud и secret_VK

3) Настроить данные для подключения к БД

## 3. Настройте файл окружения

1. Скопируйте шаблон
```bash
cp .env.example .env
```

2. Откройте файл в редакторе
```bash
nano .env  # или используйте notepad .env в Windows
```

3. ЗАПОЛНИТЕ ВСЕ ПУСТЫЕ ЗНАЧЕНИЯ как показано ниже:
```bash
 === MySQL ===
MYSQL_ROOT_PASSWORD=StrongRootPass123!
MYSQL_DATABASE=requests_db
MYSQL_USER=user.user
MYSQL_PASSWORD=pass_key
DB_HOST=mysql
DB_PORT=3306

 === VK API ===
GROUP_ID=25923743
ACCESS_TOKEN=vk1.a.8326732332  # ВАШ РЕАЛЬНЫЙ ТОКЕН
VERSION=5.188
SECRET_KEY=j389eijjve
CONFIRMATION_TOKEN=83849mj  # ВАШ РЕАЛЬНЫЙ ТОКЕН

 === Yandex Cloud ===
YANDEX_FOLDER_ID=dj7838hfre  # ВАШ РЕАЛЬНЫЙ FOLDER_ID
YANDEX_AUTH=vm4894jfjv  # ВАШ РЕАЛЬНЫЙ IAM-ТОКЕН
```

## 4. Инструкция по запуску 

Команды выполняются по очереди в терминале

1) Подготовка
```bash
cd vk-bot-education

docker --version  # Должна быть версия 20+
docker-compose --version  # Должна быть версия 2+


ls -la  # Должны быть: docker-compose.yml, python_app_dz/, mysql_dz_zaila/, .env
```

2)Сборка и запуск
```bash 
# ВСЁ соберётся и запустится автоматически:
docker-compose up --build -d

# Что делает эта команда:
# --build → пересобирает образы если изменились файлы
# -d     → запуск в фоновом режиме (detached)
```
3)Проверка работы

# 1. Проверьте статус контейнеров
```bash
docker-compose ps
# ДОЛЖНО БЫТЬ:
# Название              Статус    Порты
# app_container_dz      Up        0.0.0.0:5000->5000/tcp
# mysql_container_dz    Up        0.0.0.0:3306->3306/tcp
```
# 2. Проверьте логи (первые 20 строк)
```bash
docker-compose logs --tail=20 app
# Успешный запуск: "Running on http://0.0.0.0:5000"
```
# 3. Проверьте подключение к БД
```bash
curl http://localhost:5000/test-db

# Ответ: {ok}
```

## 5. Настройка VK CallBack API

### Куда отправлять запросы от ВК:

Откройте настройки вашего сообщества VK

Перейдите: Управление → Настройки → Работа с API

В разделе Callback API укажите:

URL: https://ВАШ_СЕРВЕР_ИЛИ_IP/callback

Для локального тестирования используйте ngrok: ngrok http 5000

Тип события: "Входящее сообщение"

Версия API: 5.199

Секретный ключ: из .env файла (параметр SECRET_KEY)

## 6. Тестирование через Postman

```bash# Отправьте тестовый запрос
POST http://localhost:5000/callback
Content-Type: application/json

{
    "secret": "4r8fhf84hfh4f",
    "type": "message_new",
    "object": {
        "message": {
            "from_id": 100000000000000,
            "text": "Какие сроки выполнения проекта?"
        }
    }
}
```

## 7. Администрирование и устранение неполадок


Действие	        Команда	                                                        Описание
Запуск	            docker-compose up -d	                                        Запуск без пересборки
Остановка	        docker-compose down	                                            Остановить все контейнеры
Перезапуск	        docker-compose restart	                                        Быстрый перезапуск
Просмотр логов	    docker-compose logs -f app	                                    Логи в реальном времени
Вход в контейнер	docker-compose exec app sh	                                    Войти в контейнер приложения
Проверить БД	    docker-compose exec mysql mysql -u Zaika.denis -p requests_db	Подключиться к MySQL

## 8. Структура проекта 

Ваш компьютер/сервер
└── Docker Engine
    ├── Образ "python_app_dz" (порт 5000)
    │   ├── Python 3.12
    │   ├── Flask приложение
    │   ├── VK Bot логика
    │   └── YandexGPT клиент
    └── Образ "mysql_dz_zaila" (порт 3306)
        ├── MySQL 8
        └── База данных requests_db