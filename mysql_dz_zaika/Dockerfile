FROM mysql:latest

# Копируем SQL-скрипт для инициадизации БД
COPY init.sql /docker-entrypoint-initdb.d/

# Публикуем порт 3306, чтобы получить доступ к серверу
EXPOSE 3306