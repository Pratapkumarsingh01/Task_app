# Bhojyam - Restaurant Task Management System

A scalable multi-tenant SaaS restaurant task management system built for handling 500+ restaurants with real-time collaboration and offline-first mobile experience.

## Architecture Overview

### Backend (NestJS + TypeScript)
- **Multi-tenant Design**: Restaurant-based data isolation
- **Real-time Updates**: WebSocket gateway with Redis scaling
- **Performance Optimized**: PostgreSQL with proper indexing, Redis caching
- **Security**: JWT authentication, role-based access control, rate limiting
- **Offline Support**: Background sync queue with conflict resolution

### Mobile App (Flutter)
- **Offline-First**: Local storage with background sync
- **Real-time UI**: Optimistic updates with WebSocket integration
- **Multi-language**: English + Hindi support
- **Modern UX**: Dark mode, touch-friendly interface

## Tech Stack

### Backend
- **Framework**: NestJS with TypeScript
- **Database**: PostgreSQL with TypeORM
- **Cache**: Redis for sessions and WebSocket scaling
- **Authentication**: JWT with refresh tokens
- **Real-time**: Socket.IO with Redis adapter
- **Validation**: Class-validator with proper DTOs

### Mobile
- **Framework**: Flutter (Android-first)
- **State Management**: Provider/Bloc
- **Local Storage**: SQLite/Hive for offline data
- **Networking**: Dio with retry logic
- **Real-time**: Socket.IO client

## Project Structure

```
bhojyam/
├── backend/                 # NestJS API server
│   ├── src/
│   │   ├── auth/            # Authentication & JWT
│   │   ├── users/           # User management
│   │   ├── restaurants/     # Multi-tenant restaurant data
│   │   ├── tasks/           # Core task management
│   │   ├── activity/        # Audit logging
│   │   ├── gateway/         # WebSocket gateway
│   │   ├── common/          # Shared utilities
│   │   └── config/          # Database & Redis config
│   └── package.json
├── mobile/                  # Flutter mobile app
│   ├── lib/
│   │   ├── screens/         # UI screens
│   │   ├── services/        # API & sync services
│   │   ├── models/          # Data models
│   │   └── utils/           # Utilities
│   └── pubspec.yaml
└── README.md
```

## Performance Targets

- **Dashboard Load**: < 1 second
- **Real-time Latency**: < 500ms
- **Daily Task Capacity**: 20,000+ tasks
- **Concurrent Users**: 500+ restaurants

## Key Features

### Multi-tenant Architecture
- Restaurant-based data isolation
- Role-based access control (Owner, Manager, Staff)
- Subscription-based scaling

### Real-time Collaboration
- Live task updates
- User presence indicators
- Conflict resolution for offline changes

### Offline-First Mobile
- Optimistic UI updates
- Background sync queue
- Conflict detection and resolution

### Enterprise Features
- Activity audit logs
- API rate limiting
- Production-ready logging
- Backup and recovery strategy

## Getting Started

### Prerequisites
- Node.js 18+
- PostgreSQL 14+
- Redis 6+
- Flutter 3+

### Backend Setup
```bash
cd backend
npm install
cp .env.example .env
# Configure database and Redis in .env
npm run start:dev
```

### Mobile Setup
```bash
cd mobile
flutter pub get
flutter run
```

## Environment Variables

See `.env.example` for complete configuration options including:
- Database connection
- Redis configuration
- JWT secrets
- Rate limiting
- File upload settings

## API Documentation

Once running, visit `http://localhost:3001/api/docs` for Swagger documentation.

## License

MIT License - see LICENSE file for details.
