# LinguaPro - AI-Powered Language Learning Platform

A full-stack language learning application with AI integration, gamification, and Duolingo-inspired UI.

## Features

- **18 Lessons per Language** (Spanish, French, German, Japanese + 6 more)
- **CEFR Levels**: A1, A2, B1, B2, C1, C2 (3 lessons per level)
- **Interactive Exercises**: Flashcards, Fill-in-blank, Matching, Multiple Choice, Sentence Order
- **AI Chat**: Practice conversations with Gemini AI
- **Gamification**: Streaks, badges, leaderboards, quests
- **Language Switcher**: Support for multiple languages
- **Bilingual Mode**: English translations for lower levels
- **Dark Theme UI**: Modern, Duolingo-inspired design

## Tech Stack

### Frontend
- React + TypeScript
- Vite
- Tailwind CSS
- Zustand (state management)
- React Router

### Backend
- Node.js + Express
- TypeScript
- Google Gemini API
- File-based lesson storage (JSON)

## Setup

### Frontend
```bash
cd frontend
npm install
npm run dev
```

### Backend
```bash
cd backend
npm install
# Create .env file with:
# GEMINI_API_KEY=your_key_here
# PORT=3001
npm run dev
```

## Project Structure

```
lingua-pro/
├── frontend/          # React + Vite
│   ├── src/
│   │   ├── components/
│   │   ├── pages/
│   │   ├── store/
│   │   ├── services/
│   │   └── types/
├── backend/           # Node.js + Express
│   ├── src/
│   │   ├── routes/
│   │   ├── controllers/
│   │   ├── services/
│   │   └── data/lessons/
└── shared/            # Shared types
```

## Environment Variables

Backend `.env`:
```
PORT=3001
GEMINI_API_KEY=your_gemini_api_key_here
JWT_SECRET=your_jwt_secret_here
NODE_ENV=development
```

Frontend `.env`:
```
VITE_API_URL=http://localhost:3001/api
```

## Usage

1. Start backend: `cd backend && npm run dev`
2. Start frontend: `cd frontend && npm run dev`
3. Open http://localhost:5173
4. Sign up and select a language
5. Start learning!

## Lesson Structure

Each lesson includes:
- Vocabulary with translations
- Grammar points
- Interactive exercises
- AI chat scenario

Lessons unlock after achieving ≥70% score.

## License

MIT

