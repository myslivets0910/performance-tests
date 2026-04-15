 # 1.  Используется образ с Python версии 3.11.
FROM python:3.11
 # 2. Устанавливаем рабочую директория /app внутри контейнера.
WORKDIR /app
 # 3. Копируем все файлы из текущей папки (включая docker_example.py) в /app
COPY . .
 # 4. Устанавливаем библиотеку termcolor (с помощью pip).
RUN pip install --no-cache-dir termcolor
 # 5. Указываем команду для запуска скрипта
CMD ["python", "docker_example.py"]