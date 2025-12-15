# образ с конкретной версией
FROM python:3.12-slim

# установка рабочей директории
WORKDIR /my_app

# копируем только requirements.txt для установки зависимостей
COPY requirements.txt .

# установка зависимосетй без кэширования
RUN pip install --no-cache-dir -r requirements.txt

# копируем остальные файлы
COPY . .

# открываем порт приложения
EXPOSE 5000

# запускаем приложение
CMD ["python", "vk_bot_ya_cloud.py"]