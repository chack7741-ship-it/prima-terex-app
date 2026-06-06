# 🚀 Prima Terex - Инструкция по установке и запуску

## Требования

- Node.js 18+
- Flutter SDK 3.0+
- PostgreSQL 14+
- Docker (опционально)
- npm или yarn

## 1️⃣ Backend Setup

### Шаг 1: Перейти в папку backend
```bash
cd backend
```

### Шаг 2: Установить зависимости
```bash
npm install
```

### Шаг 3: Создать .env файл
```bash
cp .env.example .env
```

### Шаг 4: Запустить PostgreSQL (через Docker)
```bash
docker-compose up -d
```

### Шаг 5: Инициализировать БД
```bash
# Подключиться к PostgreSQL
psql -h localhost -U postgres -d prima_terex

# Выполнить schema.sql
\i src/db/schema.sql
```

### Шаг 6: Запустить dev сервер
```bash
npm run dev
```

Сервер будет доступен на: http://localhost:5000

## 2️⃣ Frontend Setup (Mobile App)

### Шаг 1: Перейти в папку frontend
```bash
cd frontend
```

### Шаг 2: Получить зависимости
```bash
flutter pub get
```

### Шаг 3: Запустить приложение

**Для Android:**
```bash
flutter run
```

**Для iOS:**
```bash
flutter run -d iphone
```

**Для web (тестирование):**
```bash
flutter run -d chrome
```

## 3️⃣ Admin Dashboard Setup

### Шаг 1: Перейти в папку admin-dashboard
```bash
cd admin-dashboard
```

### Шаг 2: Установить зависимости
```bash
npm install
```

### Шаг 3: Запустить dev сервер
```bash
npm run dev
```

Дашборд будет доступен на: http://localhost:5173

## 🔑 Тестовые учетные данные

### Рабочий:
- **Телефон:** +7 (900) 000-00-01
- **Пароль:** password123
- **Роль:** worker

### Бригадир:
- **Телефон:** +7 (900) 000-00-02
- **Пароль:** password123
- **Роль:** brigadir

### Администратор:
- **Телефон:** +7 (900) 000-00-03
- **Пароль:** password123
- **Роль:** admin

## 📊 API Endpoints

### Health Check
```
GET /health
```

### Dashboard Stats
```
GET /api/v1/dashboard/stats
```

## 🐛 Troubleshooting

### PostgreSQL не подключается
```bash
# Проверить, что контейнер запущен
docker ps

# Перезапустить контейнер
docker-compose restart
```

### Flutter не находит зависимости
```bash
flutter pub get
flutter pub upgrade
```

### Порт 5000 занят
```bash
# Изменить PORT в .env
PORT=5001
```

## 📦 Структура файлов

```
prima-terex-app/
├── backend/
│   ├── src/
│   │   ├── index.ts           # Entry point
│   │   └── db/
│   │       └── schema.sql     # Database schema
│   ├── package.json
│   ├── tsconfig.json
│   ├── .env.example
│   └── docker-compose.yml
│
├── frontend/
│   ├── lib/
│   │   ├── main.dart          # Entry point
│   │   ├── screens/           # UI экраны
│   │   ├── models/            # Data models
│   │   └── services/          # API сервисы
│   ├── pubspec.yaml
│   └── analysis_options.yaml
│
├── admin-dashboard/
│   ├── index.html
│   └── package.json
│
└── README.md
```

## 🚀 Deployment

### Backend (Heroku/Railway)
```bash
git push heroku main
```

### Frontend (Play Store/App Store)
```bash
# Android
flutter build apk --release

# iOS
flutter build ios --release
```

### Admin Dashboard (Vercel/Netlify)
```bash
vercel --prod
```

## ⁉️ Вопросы?

Если у вас возникли проблемы, обратитесь в документацию или создайте issue в репозитории.
