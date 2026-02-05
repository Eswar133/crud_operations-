# 🚀 Deployment & Scalability Guide

## Deployment Guide

### Option 1: Local Development

#### Prerequisites
- Node.js 14+ installed
- MongoDB running locally

#### Steps

1. **Backend Setup**
   ```bash
   cd backend
   npm install
   cp .env.example .env
   npm run dev
   ```

2. **Frontend Setup** (new terminal)
   ```bash
   cd frontend
   npm install
   npm start
   ```

3. **Access the app**
   - Frontend: http://localhost:3000
   - Backend API: http://localhost:5000
   - API Docs: http://localhost:5000/api-docs

---

### Option 2: Docker Compose (Recommended for Production)

#### Prerequisites
- Docker and Docker Compose installed

#### Steps

1. **Clone repository**
   ```bash
   git clone <repo-url>
   cd crud_operations
   ```

2. **Create environment files**
   ```bash
   cp backend/.env.example backend/.env
   cp frontend/.env.example frontend/.env
   ```

3. **Update `.env` files**
   ```
   backend/.env:
   MONGODB_URI=mongodb://admin:password123@mongodb:27017/crud_api?authSource=admin
   JWT_SECRET=change_this_to_random_string
   NODE_ENV=production
   
   frontend/.env:
   REACT_APP_API_URL=http://localhost:5000/api/v1
   ```

4. **Start services**
   ```bash
   docker-compose up -d
   ```

5. **Access the app**
   - Frontend: http://localhost:3000
   - Backend API: http://localhost:5000
   - API Docs: http://localhost:5000/api-docs
   - MongoDB: localhost:27017

6. **Stop services**
   ```bash
   docker-compose down
   ```

---

### Option 3: Heroku (Backend only)

#### Prerequisites
- Heroku CLI installed
- Heroku account

#### Steps

1. **Create Heroku app**
   ```bash
   heroku login
   heroku create your-app-name
   ```

2. **Add MongoDB Atlas URI**
   ```bash
   heroku config:set MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/crud_api?retryWrites=true&w=majority
   heroku config:set JWT_SECRET=your_random_secret_key
   heroku config:set NODE_ENV=production
   ```

3. **Deploy**
   ```bash
   cd backend
   git push heroku main
   ```

4. **View logs**
   ```bash
   heroku logs --tail
   ```

5. **Access API**
   - https://your-app-name.herokuapp.com/api-docs

---

### Option 4: AWS (EC2)

#### Prerequisites
- AWS EC2 instance (Ubuntu 20.04+)
- SSH access configured

#### Steps

1. **Connect to EC2 instance**
   ```bash
   ssh -i your-key.pem ubuntu@your-ec2-ip
   ```

2. **Install dependencies**
   ```bash
   sudo apt update
   sudo apt install -y nodejs npm mongodb
   ```

3. **Clone repository**
   ```bash
   git clone <repo-url>
   cd crud_operations
   ```

4. **Setup and start**
   ```bash
   cd backend
   npm install
   cp .env.example .env
   npm install -g pm2
   pm2 start src/index.js --name "crud-api"
   pm2 save
   ```

5. **Start MongoDB**
   ```bash
   sudo systemctl start mongodb
   sudo systemctl enable mongodb
   ```

6. **Configure security group**
   - Allow ports 5000 (API) and 3000 (Frontend)
   - Allow port 22 (SSH)

---

### Option 5: DigitalOcean App Platform

#### Steps

1. **Push to GitHub**
   ```bash
   git remote add origin <github-url>
   git push origin main
   ```

2. **Connect DigitalOcean**
   - Go to app.digitalocean.com
   - Create new app
   - Select GitHub repository
   - Configure environment variables

3. **Deploy**
   - DigitalOcean auto-deploys on push

---

## Scalability Architecture

### Current (Single Server)
```
┌─────────────────┐
│   Client        │
└────────┬────────┘
         │
    ┌────▼────────────────────┐
    │   Express Server        │
    │   - Auth                │
    │   - Tasks               │
    │   - Error Handling      │
    └────┬────────────────────┘
         │
         ▼
    ┌─────────────┐
    │  MongoDB    │
    └─────────────┘
```

### Recommended Production (Microservices)
```
                    ┌─────────────────┐
                    │  Clients        │
                    │  (Web/Mobile)   │
                    └────────┬────────┘
                             │
                    ┌────────▼─────────┐
                    │   Load Balancer  │
                    │   (Nginx/HAProxy)│
                    └────────┬─────────┘
        ┌───────────────┬────┴────┬───────────────┐
        │               │         │               │
        ▼               ▼         ▼               ▼
   ┌──────────┐  ┌──────────┐ ┌──────────┐  ┌──────────┐
   │ Auth Svc │  │ Task Svc │ │ User Svc │  │ Auth Svc │
   │(Node 1)  │  │(Node 1)  │ │(Node 1)  │  │(Node 2)  │
   └─────┬────┘  └─────┬────┘ └─────┬────┘  └─────┬────┘
         │              │            │             │
         └──────────────┼────────────┼─────────────┘
                        │            │
                   ┌────▼────┬───────▼──┐
                   │  Redis  │ MongoDB  │
                   │ (Cache) │ Cluster  │
                   └─────────┴──────────┘
```

---

## Performance Optimization

### 1. Database Optimization

```javascript
// Add indexes in MongoDB
db.users.createIndex({ email: 1 }, { unique: true });
db.tasks.createIndex({ userId: 1, createdAt: -1 });
db.tasks.createIndex({ status: 1, priority: 1 });
```

### 2. Caching with Redis

```javascript
const redis = require('redis');
const client = redis.createClient();

// Cache user data
router.get('/users/:id', async (req, res) => {
  const cacheKey = `user:${req.params.id}`;
  
  // Check cache
  const cached = await client.get(cacheKey);
  if (cached) return res.json(JSON.parse(cached));
  
  // Fetch from DB
  const user = await User.findById(req.params.id);
  
  // Store in cache (1 hour)
  await client.setEx(cacheKey, 3600, JSON.stringify(user));
  
  res.json(user);
});
```

### 3. Connection Pooling

```javascript
// In backend/src/config/database.js
mongoose.connect(uri, {
  maxPoolSize: 10,
  minPoolSize: 2,
  maxIdleTimeMS: 45000
});
```

### 4. API Rate Limiting

```javascript
const rateLimit = require('express-rate-limit');

const limiter = rateLimit({
  windowMs: 15 * 60 * 1000, // 15 minutes
  max: 100, // limit each IP to 100 requests per windowMs
  message: 'Too many requests, please try again later.'
});

app.use('/api/', limiter);
```

### 5. Pagination

```javascript
// API already supports pagination
// GET /api/v1/tasks?page=1&limit=10
```

### 6. Compression

```javascript
const compression = require('compression');
app.use(compression());
```

### 7. Monitoring & Logging

```javascript
const winston = require('winston');

const logger = winston.createLogger({
  level: 'info',
  format: winston.format.json(),
  transports: [
    new winston.transports.File({ filename: 'error.log', level: 'error' }),
    new winston.transports.File({ filename: 'combined.log' })
  ]
});

app.use((req, res, next) => {
  logger.info(`${req.method} ${req.path}`);
  next();
});
```

---

## Kubernetes Deployment

### Prerequisites
- Kubernetes cluster (EKS, GKE, AKS, or local minikube)
- kubectl CLI

### Example manifests

**deployment.yaml**
```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: crud-api
spec:
  replicas: 3
  selector:
    matchLabels:
      app: crud-api
  template:
    metadata:
      labels:
        app: crud-api
    spec:
      containers:
      - name: crud-api
        image: your-registry/crud-api:latest
        ports:
        - containerPort: 5000
        env:
        - name: MONGODB_URI
          valueFrom:
            secretKeyRef:
              name: mongodb-secret
              key: uri
        - name: JWT_SECRET
          valueFrom:
            secretKeyRef:
              name: jwt-secret
              key: secret
        resources:
          requests:
            memory: "256Mi"
            cpu: "250m"
          limits:
            memory: "512Mi"
            cpu: "500m"
        livenessProbe:
          httpGet:
            path: /health
            port: 5000
          initialDelaySeconds: 30
          periodSeconds: 10
```

**service.yaml**
```yaml
apiVersion: v1
kind: Service
metadata:
  name: crud-api-service
spec:
  type: LoadBalancer
  ports:
  - port: 80
    targetPort: 5000
  selector:
    app: crud-api
```

**Deploy to Kubernetes**
```bash
kubectl apply -f deployment.yaml
kubectl apply -f service.yaml
kubectl get services
```

---

## Monitoring & Logging

### Prometheus Metrics

```javascript
const prometheus = require('prom-client');

const httpRequestDuration = new prometheus.Histogram({
  name: 'http_request_duration_seconds',
  help: 'Duration of HTTP requests in seconds',
  buckets: [0.1, 0.5, 1, 2, 5]
});

app.use((req, res, next) => {
  const start = Date.now();
  res.on('finish', () => {
    const duration = (Date.now() - start) / 1000;
    httpRequestDuration.observe(duration);
  });
  next();
});

app.get('/metrics', (req, res) => {
  res.set('Content-Type', prometheus.register.contentType);
  res.end(prometheus.register.metrics());
});
```

### Grafana Dashboard
- Add Prometheus as datasource
- Create dashboards for:
  - Request rate
  - Response time
  - Error rate
  - Database connections
  - Memory usage

---

## Cost Optimization

| Platform | Cost (Monthly) | Notes |
|----------|---|---|
| Heroku | $50-200 | Easy deployment, good for small apps |
| AWS EC2 | $10-50 | Pay per use, requires management |
| DigitalOcean | $5-24 | Affordable, simple interface |
| Google Cloud Run | Pay per request | Serverless, auto-scaling |

---

## Checklist for Production

- [ ] Enable HTTPS/SSL
- [ ] Change all default credentials
- [ ] Set up automated backups
- [ ] Configure firewall rules
- [ ] Set up monitoring and alerts
- [ ] Implement rate limiting
- [ ] Add request logging
- [ ] Configure CORS properly
- [ ] Use environment variables
- [ ] Set up CI/CD pipeline
- [ ] Regular security audits
- [ ] Database replication
- [ ] Load testing completed

---

**Last Updated**: February 5, 2026
