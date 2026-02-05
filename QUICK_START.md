# ⚡ Quick Start Guide

Get the CRUD API running in 5 minutes!

## 🎯 Prerequisites

- **Node.js** 14+ ([Download](https://nodejs.org/))
- **MongoDB** (local or [MongoDB Atlas](https://www.mongodb.com/cloud/atlas))
- **Git** ([Download](https://git-scm.com/))

## 🚀 Fastest Setup (Local Development)

### 1. Clone & Install Backend
```bash
cd backend
npm install
cp .env.example .env
```

### 2. Start MongoDB
```bash
# Windows: Open MongoDB command line
mongod

# macOS: Using Homebrew
brew services start mongodb-community

# Or use MongoDB Atlas (cloud)
# Update MONGODB_URI in .env
```

### 3. Start Backend Server
```bash
npm run dev
```
✅ Server running on `http://localhost:5000`
📚 Swagger Docs: `http://localhost:5000/api-docs`

### 4. Install & Start Frontend (new terminal)
```bash
cd frontend
npm install
npm start
```
✅ Frontend running on `http://localhost:3000`

## 📝 Test the API

### Register a User
```bash
curl -X POST http://localhost:5000/api/v1/auth/register \
  -H "Content-Type: application/json" \
  -d '{"name":"Alice","email":"alice@test.com","password":"password123"}'
```

### Login
```bash
curl -X POST http://localhost:5000/api/v1/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"alice@test.com","password":"password123"}'
```

Save the token from response and use in further requests:
```bash
TOKEN="eyJhbGciOiJIUzI1NiIs..."
```

### Create a Task
```bash
curl -X POST http://localhost:5000/api/v1/tasks \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"title":"Learn API Design","description":"Study REST principles","priority":"high"}'
```

### Get All Tasks
```bash
curl -X GET http://localhost:5000/api/v1/tasks \
  -H "Authorization: Bearer $TOKEN"
```

## 🐳 Docker Setup (1 Command)

```bash
# Start all services
docker-compose up

# Stop services
docker-compose down
```

Access at:
- Frontend: http://localhost:3000
- Backend: http://localhost:5000
- Docs: http://localhost:5000/api-docs
- MongoDB: localhost:27017

## 📊 Project Statistics

- **Backend**: 5 API routes, 3 models, JWT auth
- **Frontend**: 5 pages, 4 components, responsive design
- **Database**: MongoDB with 2 collections
- **API Docs**: Swagger/OpenAPI integration
- **Security**: Bcryptjs, JWT, CORS, Helmet
- **Code**: ~2000 lines of production code

## 🔗 Important Links

| Resource | URL |
|----------|-----|
| Frontend | http://localhost:3000 |
| API | http://localhost:5000/api/v1 |
| API Docs | http://localhost:5000/api-docs |
| Health Check | http://localhost:5000/health |

## 🔑 Demo Credentials

Try with these credentials (after registration):
- Email: `demo@example.com`
- Password: `demo123456`

Or register your own account!

## 🆘 Troubleshooting

| Issue | Solution |
|-------|----------|
| Cannot connect to MongoDB | Ensure MongoDB is running (`mongod` or `brew services start mongodb-community`) |
| Port 5000 already in use | Change PORT in backend/.env or kill process using port |
| CORS errors | Ensure backend is running before starting frontend |
| Token expired | Login again to get new token |
| Build errors | Delete node_modules and reinstall: `rm -rf node_modules && npm install` |

## 📚 Full Documentation

- [README.md](./README.md) - Complete project overview
- [DEPLOYMENT_GUIDE.md](./DEPLOYMENT_GUIDE.md) - Production deployment
- [API Docs](http://localhost:5000/api-docs) - Interactive Swagger UI

## 🎓 Learning Resources

- [REST API Best Practices](https://restfulapi.net/)
- [JWT Authentication](https://jwt.io/introduction)
- [MongoDB Docs](https://docs.mongodb.com/)
- [Express.js Guide](https://expressjs.com/)
- [React Docs](https://react.dev/)

## ✅ Next Steps

1. ✅ Run the application locally
2. ✅ Create an account via frontend
3. ✅ Create and manage tasks
4. ✅ Test API endpoints with Postman
5. ✅ Review code structure
6. ✅ Deploy to production
7. ✅ Add monitoring and logging

## 💡 Pro Tips

- Use Postman collection: Import `POSTMAN_COLLECTION.json`
- Check API logs for debugging: `npm run dev` shows real-time requests
- Database: Run `mongosh` to inspect MongoDB
- Frontend: Use browser DevTools (F12) for debugging
- VS Code: Install REST Client extension for API testing

---

**Ready to build?** Start with the Backend Setup above! 🚀

Last Updated: February 5, 2026
