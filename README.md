# InsureAI Full Stack Platform

Desktop-focused InsureAI dashboard with a working backend API, AI-powered policy analysis, chat assistant, and claim risk simulation model built from scratch.

## Setup

1. Install frontend dependencies:

```powershell
npm install
```

2. Install backend dependencies:

```powershell
npm --prefix backend install
```

3. Configure API base URL:

```powershell
copy .env.example .env
```

Set `VITE_API_BASE_URL` in `.env`, for example:

```env
VITE_API_BASE_URL=http://localhost:8000/api
GROQ_API_KEY=PASTE_YOUR_GROQ_API_KEY_HERE
GROQ_MODEL=llama-3.1-8b-instant
```

Assistant provider priority:
- `GROQ_API_KEY` (Groq direct)
- `OPENROUTER_API_KEY` (fallback)
- built-in local fallback responses

## Run Full Stack (Recommended)

```powershell
npm run dev:full
```

This starts:
- frontend on Vite
- backend API on `http://localhost:8000`

## Run Only Frontend

```powershell
npm run dev
```

## Run Only Backend

```powershell
npm run dev:backend
```

## Build (Web)

```powershell
npm run build
```

## Run as Windows Desktop App (Electron)

```powershell
npm run electron:dev
```

## Build Windows Installer (NSIS)

```powershell
npm run electron:dist
```

Output installer files are generated in the `release` folder.

## API Endpoints Used

- `GET /api/health`
- `GET /api/dashboard/:section`
- `POST /api/policy/analyze`: multipart form-data with `document` and `language`
- `POST /api/assistant/ask`: JSON body with `question`
- `POST /api/simulate/claim`: JSON claim payload for AI risk scoring

## AI Components Implemented

- Logistic regression model trained from synthetic insurance data in `backend/src/ai/logisticModel.js`
- Claim risk scoring engine with feature extraction in `backend/src/services/riskEngine.js`
- Policy text exclusion summarizer in `backend/src/services/riskEngine.js`
- Rule-grounded assistant response engine in `backend/src/services/assistantEngine.js`

## Model Operations

```powershell
npm --prefix backend run model:status
npm --prefix backend run model:train
```

Additional model APIs:

- `GET /api/model/status`
- `POST /api/model/retrain`

If API is not configured, the UI shows fallback status messages instead of failing silently.
