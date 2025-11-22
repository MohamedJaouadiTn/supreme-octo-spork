# LinguaPro - Quick Start Guide

## Prerequisites
- Node.js (v18 or later)
- npm or yarn

## Installation

### 1. Install Dependencies

**Backend:**
```bash
cd backend
npm install
```

**Frontend:**
```bash
cd frontend
npm install
```

### 2. Environment Setup

The `.env` file in the `backend` directory is already configured with:
```
GEMINI_API_KEY=AIzaSyCU-AkK0jdnCNoZPxc4a5FegOf1FnarruU
PORT=3001
```

### 3. Start the Application

**Option A: Run both servers (Recommended)**

Terminal 1 - Backend:
```bash
cd backend
npm run dev
```

Terminal 2 - Frontend:
```bash
cd frontend
npm run dev
```

**Option B: Run backend if not already running**
```bash
cd backend
npm run dev
```

The frontend should already be running on `http://localhost:5175`

## Access the Application

1. **Frontend**: Open your browser to `http://localhost:5175`
2. **Backend API**: Running on `http://localhost:3001`

## Features

### Authentication
- **Login**: Use username and password
- **Sign Up**: Create new account with password protection

### Language Learning
- **4 Languages**: Spanish (es), French (fr), German (de), Japanese (jp)
- **6 CEFR Levels**: A1, A2, B1, B2, C1, C2
- **3 Lessons per level**: 18 lessons total per language

### Core Features
1. **Learn**: Complete lessons to progress through levels
2. **AI Chat Practice**: Practice conversations with AI (use "PRACTICE" in sidebar)
3. **Leaderboards**: Compete with other learners
4. **Profile Settings**: Manage your account and preferences

### Learning Mechanics
- **Hearts System**: Start with 5 hearts, lose 1 per mistake
- **Progress Unlocking**: Complete lessons with ≥70% to unlock next lesson
- **Streak Tracking**: Build your daily learning streak
- **Text-to-Speech**: Auto-play enabled for all vocabulary

## Navigation

### Desktop
- Use the left sidebar to navigate between sections

### Mobile
- Tap the ☰ menu button (top-left) to open navigation
- All features are fully responsive

## Lesson Structure

Each lesson includes:
1. **Vocabulary**: Flashcards with audio pronunciation
2. **Grammar**: Key grammar points
3. **Exercises**:
   - Flashcards
   - Fill in the blank
   - Multiple choice
   - Sentence ordering
   - Matching pairs

## API Endpoints

### Authentication
- POST `/api/auth/signup` - Create new account
- POST `/api/auth/login` - Login
- GET `/api/auth/user/:id` - Get user data
- PUT `/api/auth/user/:id` - Update user

### Lessons
- GET `/api/lessons/:language` - Get all lessons for a language
- GET `/api/lessons/:language/:level` - Get lessons by level
- GET `/api/lessons/:language/:level/:lessonId` - Get specific lesson

### AI Features
- POST `/api/chat` - Chat with AI for practice
- POST `/api/evaluation/lesson` - Evaluate lesson completion
- POST `/api/evaluation/coaching` - Get AI coaching

## Database

- **Type**: SQLite
- **Location**: `backend/data/linguapro.db`
- **Auto-created**: Database and tables are created automatically on first run

## Troubleshooting

### Backend not connecting
1. Check if backend is running: `http://localhost:3001/api/health`
2. Verify `.env` file exists in `backend` directory
3. Check console for errors

### Lessons not loading
1. Ensure backend is running
2. Check browser console for API errors
3. Verify language code mapping:
   - `es` → Spanish
   - `fr` → French
   - `de` → German
   - `jp` → Japanese

### AI Chat not working
1. Verify Gemini API key in `backend/.env`
2. Check backend logs for API errors
3. Ensure you're sending messages in the chat interface

## Development

### Project Structure
```
├── backend/
│   ├── src/
│   │   ├── controllers/    # Request handlers
│   │   ├── routes/         # API routes
│   │   ├── services/       # Business logic
│   │   ├── database/       # Database operations
│   │   └── data/lessons/   # Lesson JSON files
│   └── .env                # Environment variables
├── frontend/
│   └── src/
│       ├── components/     # Reusable components
│       ├── pages/          # Page components
│       ├── store/          # State management
│       ├── services/       # API client
│       └── utils/          # Utilities
└── shared/
    └── types/              # Shared TypeScript types
```

### Key Technologies
- **Frontend**: React 19, TypeScript, Vite, Tailwind CSS, Zustand
- **Backend**: Node.js, Express, TypeScript, SQLite
- **AI**: Google Gemini API
- **Audio**: Web Speech API (TTS)

## Notes

- All lesson progress is saved automatically to localStorage
- User authentication persists across sessions
- TTS is enabled by default for all new users
- Mobile UI is fully optimized for touch interactions

## Support

For issues or questions, check:
1. Browser console for frontend errors
2. Backend terminal for server errors
3. Database file in `backend/data/linguapro.db`
