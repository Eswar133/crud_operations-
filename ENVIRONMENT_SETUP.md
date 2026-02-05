# Environment Setup Guide

## Backend Environment Variables

Create `backend/.env` file with the following variables:

### Development Setup
```env
# Server Configuration
PORT=5000
NODE_ENV=development

# Database
MONGODB_URI=mongodb://localhost:27017/crud_api

# JWT Configuration
JWT_SECRET=your_development_secret_key_min_32_chars_long
JWT_EXPIRE=7d

# CORS Configuration (optional)
CORS_ORIGIN=http://localhost:3000
```

### Production Setup
```env
# Server Configuration
PORT=5000
NODE_ENV=production

# Database (MongoDB Atlas)
MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/crud_api?retryWrites=true&w=majority

# JWT Configuration
JWT_SECRET=your_super_secret_random_key_minimum_32_characters
JWT_EXPIRE=7d

# CORS Configuration
CORS_ORIGIN=https://yourdomain.com
```

### Docker Setup
```env
# Docker Configuration
PORT=5000
NODE_ENV=production

# Database (MongoDB in Docker)
MONGODB_URI=mongodb://admin:password123@mongodb:27017/crud_api?authSource=admin

# JWT Configuration
JWT_SECRET=your_super_secret_random_key_minimum_32_characters
JWT_EXPIRE=7d

# CORS
CORS_ORIGIN=http://localhost:3000
```

## Frontend Environment Variables

Create `frontend/.env` file with the following variables:

### Development Setup
```env
# API Configuration
REACT_APP_API_URL=http://localhost:5000/api/v1

# Optional: Environment type
REACT_APP_ENV=development
```

### Production Setup
```env
# API Configuration
REACT_APP_API_URL=https://api.yourdomain.com/api/v1

# Optional: Environment type
REACT_APP_ENV=production
```

### Docker Setup
```env
# API Configuration
REACT_APP_API_URL=http://backend:5000/api/v1

# Optional: Environment type
REACT_APP_ENV=production
```

## Generate Secure JWT Secret

### Using Node.js
```bash
node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"
```

### Using OpenSSL
```bash
openssl rand -hex 32
```

### Using Python
```bash
python3 -c "import secrets; print(secrets.token_hex(32))"
```

## MongoDB Connection String Examples

### Local MongoDB
```
mongodb://localhost:27017/crud_api
```

### MongoDB with Authentication
```
mongodb://username:password@localhost:27017/crud_api?authSource=admin
```

### MongoDB Atlas (Cloud)
```
mongodb+srv://username:password@cluster0.abc123.mongodb.net/crud_api?retryWrites=true&w=majority
```

### Docker MongoDB
```
mongodb://admin:password123@mongodb:27017/crud_api?authSource=admin
```

## Environment Variables Best Practices

✅ **DO:**
- Keep `.env` files in `.gitignore`
- Use strong, random JWT secrets (32+ characters)
- Use specific database names (not just `test`)
- Set appropriate JWT expiration times
- Use HTTPS URLs in production
- Store sensitive data in `.env` only

❌ **DON'T:**
- Commit `.env` files to version control
- Share or expose JWT secrets
- Use weak passwords
- Use same secrets for dev and production
- Hardcode credentials in code
- Use default MongoDB ports without authentication

## Docker Compose Environment

The docker-compose.yml file includes:
- MongoDB with authentication (admin:password123)
- Backend service with environment variables
- Frontend service with API URL
- Network isolation
- Volume for database persistence

### Override Variables
```bash
# Set custom values when starting
docker-compose -e MONGODB_PASSWORD=custom_password up
```

## Verification Steps

### Verify Backend Setup
```bash
# Check if .env file exists
cat backend/.env

# Test MongoDB connection
mongosh "mongodb://localhost:27017/crud_api"

# Start backend and check logs
npm run dev
# Should see: ✅ Server running on port 5000
# Should see: ✅ MongoDB Connected
```

### Verify Frontend Setup
```bash
# Check if .env file exists
cat frontend/.env

# Check API connectivity
curl http://localhost:5000/health
# Should return: { "success": true, "message": "API is running" }

# Start frontend
npm start
# Should see: Compiled successfully!
```

## Common Issues

| Issue | Solution |
|-------|----------|
| `MongooseError: Cannot connect to MongoDB` | Check MONGODB_URI and ensure MongoDB is running |
| `JWT secret not provided` | Add JWT_SECRET to .env file |
| `CORS error` | Ensure REACT_APP_API_URL matches backend URL |
| `PORT already in use` | Change PORT in .env or kill process using port |
| `React app can't reach API` | Check REACT_APP_API_URL format (include /api/v1) |

## Security Reminders

🔒 **JWT Secret Security**
- Minimum 32 characters
- Use random bytes, not dictionary words
- Different for each environment
- Never commit to version control

🔒 **Database Password Security**
- Use strong passwords (16+ characters)
- Mix of uppercase, lowercase, numbers, symbols
- Avoid common names
- Rotate regularly in production

🔒 **Production Checklist**
- [ ] Change all default credentials
- [ ] Use production-grade JWT secret
- [ ] Use MongoDB Atlas (managed service)
- [ ] Set NODE_ENV=production
- [ ] Use HTTPS for API endpoints
- [ ] Enable MongoDB authentication
- [ ] Set up rate limiting
- [ ] Configure firewall rules
- [ ] Enable CORS only for your domain
- [ ] Set up monitoring and alerts

## Quick Reference

**Copy these commands to quickly set up:**

```bash
# Backend setup
cd backend
cp .env.example .env
# Edit .env with your settings
npm install
npm run dev

# Frontend setup (new terminal)
cd frontend
cp .env.example .env
# Edit .env with your settings
npm install
npm start
```

---

**Last Updated**: February 5, 2026
