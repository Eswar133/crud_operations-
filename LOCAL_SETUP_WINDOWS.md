# Local Development Setup - Quick Guide

## Prerequisites Check
- ✅ Node.js 14+ installed
- ✅ MongoDB installed or access to MongoDB Atlas
- ✅ Git installed

## Step-by-Step Setup

### 1. Setup Backend

#### Navigate to backend directory
```bash
cd backend
```

#### Install dependencies
```bash
npm install
```

#### Create .env file
```bash
# Copy the example file
Copy-Item .env.example -Destination .env

# Then edit .env with your settings
```

#### Update .env with these values:
```
PORT=5000
MONGODB_URI=mongodb://localhost:27017/crud_api
JWT_SECRET=dev_secret_key_for_local_testing_min_32_chars
JWT_EXPIRE=7d
NODE_ENV=development
```

#### Start MongoDB (choose one option)

**Option A: If MongoDB installed locally**
```bash
# Windows Command Prompt or PowerShell
mongod
```

**Option B: If using MongoDB Atlas (Cloud)**
- Create account at https://www.mongodb.com/cloud/atlas
- Create a cluster
- Get connection string
- Update MONGODB_URI in .env

#### Start backend server
```bash
npm run dev
```

✅ You should see:
```
✅ Server running on port 5000
✅ MongoDB Connected: localhost
📚 API Docs: http://localhost:5000/api-docs
```

---

### 2. Setup Frontend (NEW TERMINAL)

#### Navigate to frontend directory
```bash
cd frontend
```

#### Install dependencies
```bash
npm install
```

#### Create .env file
```bash
# Copy the example file
Copy-Item .env.example -Destination .env
```

#### Start development server
```bash
npm start
```

✅ Browser should open automatically to `http://localhost:3000`

---

## Access Your Application

### Frontend
- **URL**: http://localhost:3000
- **Test Account**: Register a new one or use demo account

### Backend API
- **URL**: http://localhost:5000
- **API Docs**: http://localhost:5000/api-docs
- **Health Check**: http://localhost:5000/health

### MongoDB (if local)
- **Connection**: localhost:27017
- **Database**: crud_api

---

## Testing the API

### Via Browser
1. Go to http://localhost:3000
2. Register a new account
3. Create, edit, delete tasks

### Via Swagger UI
1. Go to http://localhost:5000/api-docs
2. Test all endpoints interactively
3. Copy the JWT token from login response

### Via Postman
1. Import `POSTMAN_COLLECTION.json`
2. Set `base_url` variable to `http://localhost:5000/api/v1`
3. Test endpoints

---

## Troubleshooting

### Backend won't start
```
Error: connect ECONNREFUSED
Solution: MongoDB is not running. Start mongod first.
```

### Port 5000 already in use
```
Solution: Change PORT in backend/.env or kill the process
```

### Frontend can't reach backend
```
Solution: Make sure backend is running on port 5000
Check: http://localhost:5000/health
```

### Clear Node modules and reinstall
```bash
# Backend
cd backend
Remove-Item -Recurse node_modules
npm install

# Frontend
cd frontend
Remove-Item -Recurse node_modules
npm install
```

---

## Terminal Setup (Recommended)

Open 3 PowerShell terminals:

**Terminal 1: MongoDB**
```bash
mongod
```

**Terminal 2: Backend**
```bash
cd backend
npm run dev
```

**Terminal 3: Frontend**
```bash
cd frontend
npm start
```

---

## Stop Services

```bash
# Backend & Frontend
Ctrl + C in each terminal

# MongoDB
Ctrl + C in MongoDB terminal
```

---

Done! Your application is now running locally. 🚀
