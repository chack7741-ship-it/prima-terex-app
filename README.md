# Prima Terex - Система управления рабочими на строительных объектах

Мобильное приложение для отслеживания рабочего времени, управления бригадами и контроля KPI на строительных объектах.

## 📱 Особенности

### Для работников:
- ✅ Вход/регистрация с "Запомнить меня"
- ✅ Отслеживание рабочего времени (начало/конец смены)
- ✅ Просмотр табеля по дням и месяцам
- ✅ Профиль сотрудника с фото
- ✅ Статусы смены ("На смене" / "Не на смене")
- ✅ Оффлайн-режим с синхронизацией

### Для бригадира:
- ✅ Подтверждение прихода бригады
- ✅ Отмечание присутствия сотрудников
- ✅ Возможность начать время за забывчивого сотрудника
- ✅ Просмотр списка с фильтрами и статусами
- ✅ Лог подтверждений и уведомлений

### Для администратора:
- ✅ Dashboard с статистикой
- ✅ Управление бригадами и сотрудниками
- ✅ Выдача роли "бригадир"
- ✅ Отчёты и KPI анализ
- ✅ Экспорт в Excel

## 🛠️ Технологический стек

- **Frontend:** Flutter (Dart) - iOS & Android
- **Backend:** Node.js + Express + TypeScript
- **База данных:** PostgreSQL
- **Аутентификация:** JWT + Refresh tokens
- **Оффлайн-режим:** SQLite
- **GPS:** Geolocator
- **Экспорт:** ExcelJS

## 📂 Структура проекта

```
prima-terex-app/
├── backend/                 # Node.js + Express сервер
│   ├── src/
│   │   ├── models/         # Модели базы данных
│   │   ├── routes/         # API маршруты
│   │   ├── controllers/    # Бизнес-логика
│   │   ├── middleware/     # Middleware (auth, validation)
│   │   ├── services/       # Сервисы (email, excel и т.д.)
│   │   ├── db/             # Конфигурация БД
│   │   └── index.ts        # Entry point
│   ├── .env.example
│   ├── docker-compose.yml
│   ├── package.json
│   └── tsconfig.json
│
├── frontend/                # Flutter приложение
│   ├── lib/
│   │   ├── models/         # Модели данных
│   │   ├── screens/        # Экраны приложения
│   │   ├── services/       # API сервисы
│   │   ├── providers/      # State management (Provider)
│   │   ├── widgets/        # Переиспользуемые компоненты
│   │   ├── utils/          # Утилиты
│   │   ├── db/             # Локальная БД (SQLite)
│   │   └── main.dart       # Entry point
│   ├── pubspec.yaml
│   └── analysis_options.yaml
│
├── admin-dashboard/         # Web админ-панель (React)
│   ├── index.html
│   ├── package.json
│   └── src/
│
└── docs/                    # Документация
```

## 🚀 Быстрый старт

### Требования:
- Flutter SDK 3.0+
- Node.js 18+
- PostgreSQL 14+
- Docker (опционально)

### Backend:
```bash
cd backend
npm install
cp .env.example .env
docker-compose up -d
npm run dev
```

### Frontend:
```bash
cd frontend
flutter pub get
flutter run
```

### Admin Dashboard:
```bash
cd admin-dashboard
npm install
npm start
```

## 🔐 Безопасность

- JWT токены с коротким сроком действия
- Refresh tokens для обновления сессии
- Хеширование паролей (bcrypt)
- Валидация всех входных данных
- HTTPS в продакшене

## 📝 Лицензия

MIT
