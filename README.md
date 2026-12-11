# Kittygram

Kittygram — Django API и React-приложение для карточек питомцев. Nginx
обслуживает фронтенд, статику и изображения и передаёт запросы API и админки
в Gunicorn. PostgreSQL и пользовательские изображения хранятся в томах Docker.

## Локальный запуск

1. Скопируйте `.env.example` в `.env`. Заполните `POSTGRES_PASSWORD`,
   `DB_PASSWORD` и `DJANGO_SECRET_KEY` разными случайными значениями.
2. Выполните `docker compose up -d --build`.
3. Откройте [Kittygram](http://127.0.0.1:9000/). Админка доступна на
   [локальном адресе](http://127.0.0.1:9000/admin/). Для создания
   администратора выполните `docker compose exec backend python manage.py createsuperuser`.

При первом запуске контейнер PostgreSQL создаёт отдельную роль приложения.
Миграции и сборка Django-статики выполняются при запуске бэкенда.

## GitHub Actions

При пуше в `main` workflow проверяет Python-код и запускает тесты обоих
приложений, затем собирает три образа. Настройте секреты Actions
`DOCKERHUB_USERNAME` и `DOCKERHUB_TOKEN` для публикации. Для уведомления
после публикации укажите `TELEGRAM_BOT_TOKEN` и `TELEGRAM_CHAT_ID`.

Для запуска из опубликованных образов укажите `DOCKERHUB_USERNAME` в `.env`
и выполните `docker compose -f docker-compose.production.yml up -d`.
При размещении за HTTPS-прокси добавьте домен в `DJANGO_ALLOWED_HOSTS` и
его полный HTTPS-адрес в `DJANGO_CSRF_TRUSTED_ORIGINS`. Внешний Nginx
должен передавать имя хоста и протокол до контейнера gateway.
