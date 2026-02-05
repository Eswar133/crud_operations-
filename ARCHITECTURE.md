# 🏗️ Architecture & System Design

## System Architecture Overview

```
┌─────────────────────────────────────────────────────────────────────┐
│                        CLIENT LAYER                                  │
├─────────────────────────────────────────────────────────────────────┤
│  ┌──────────────────┐        ┌──────────────────┐                   │
│  │  Web Browser     │        │  Mobile Browser  │                   │
│  │  (React App)     │        │  (React App)     │                   │
│  └────────┬─────────┘        └────────┬─────────┘                   │
└───────────┼────────────────────────────┼──────────────────────────────┘
            │ HTTP/HTTPS                │
            │                           │
┌───────────┼───────────────────────────┼──────────────────────────────┐
│           └───────────────┬───────────┘                               │
│                           │                                           │
│              ┌────────────▼────────────┐                             │
│              │   API Gateway/Router    │   API LAYER                │
│              │   (Reverse Proxy)       │                             │
│              └────────────┬────────────┘                             │
│                           │                                           │
├───────────────────────────┼─────────────────────────────────────────┤
│                           │                                           │
│    ┌──────────────────────▼──────────────────────┐                 │
│    │    Express.js Backend Server (Port 5000)     │                 │
│    │                                              │                 │
│    ├──────────────────────────────────────────────┤                 │
│    │ MIDDLEWARE LAYER                             │                 │
│    │ • CORS Middleware          • Body Parser     │                 │
│    │ • Helmet Security           • Authentication │                 │
│    │ • Error Handler             • Validation     │                 │
│    ├──────────────────────────────────────────────┤                 │
│    │ ROUTING LAYER                                │                 │
│    │ ├─ /api/v1/auth                             │                 │
│    │ │   ├─ POST /register                        │                 │
│    │ │   ├─ POST /login                           │                 │
│    │ │   └─ GET  /me                              │                 │
│    │ └─ /api/v1/tasks                            │                 │
│    │     ├─ POST   /                              │                 │
│    │     ├─ GET    /                              │                 │
│    │     ├─ GET    /:id                           │                 │
│    │     ├─ PUT    /:id                           │                 │
│    │     └─ DELETE /:id                           │                 │
│    ├──────────────────────────────────────────────┤                 │
│    │ CONTROLLER LAYER                             │                 │
│    │ • authController       • taskController      │                 │
│    ├──────────────────────────────────────────────┤                 │
│    │ SERVICE/LOGIC LAYER                          │                 │
│    │ • Authentication Logic      • CRUD Logic     │                 │
│    │ • Authorization Checks      • Validation     │                 │
│    ├──────────────────────────────────────────────┤                 │
│    │ MODEL LAYER (Mongoose ODM)                  │                 │
│    │ • User Schema               • Task Schema    │                 │
│    └──────────────────┬───────────────────────────┘                 │
│                       │                                              │
│ PERSISTENCE LAYER     │                                              │
│                       ▼                                              │
│            ┌─────────────────────┐                                  │
│            │    MongoDB Server   │                                  │
│            │   (Port 27017)      │                                  │
│            │                     │                                  │
│            ├─────────────────────┤                                  │
│            │  Collections:       │                                  │
│            │  • users (docs)     │                                  │
│            │  • tasks (docs)     │                                  │
│            │  • Indexes          │                                  │
│            └─────────────────────┘                                  │
└───────────────────────────────────────────────────────────────────┘
```

---

## Frontend Architecture

```
┌──────────────────────────────────────────────────────────────┐
│                    REACT APPLICATION                          │
│                                                               │
├─────────────────────────────────────────────────────────────┤
│  ROUTING LAYER (React Router v6)                            │
│  ┌─────────────────────────────────────────────────────────┐│
│  │ / (Home)                                                 ││
│  │ ├─ /login      → LoginPage                              ││
│  │ ├─ /register   → RegisterPage                           ││
│  │ ├─ /dashboard  → DashboardPage (Protected)              ││
│  │ └─ *           → Redirect to login/dashboard            ││
│  └─────────────────────────────────────────────────────────┘│
│                                                               │
├─────────────────────────────────────────────────────────────┤
│  COMPONENT LAYER                                             │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐      │
│  │   Navbar     │  │  TaskForm    │  │   TaskList   │      │
│  │  - Logo      │  │  - Input     │  │  - Display   │      │
│  │  - Nav Links │  │  - Validation│  │  - Filter    │      │
│  │  - Logout    │  │  - Submit    │  │  - Actions   │      │
│  └──────────────┘  └──────────────┘  └──────────────┘      │
│  ┌──────────────┐                                           │
│  │    Alert     │                                           │
│  │  - Success   │                                           │
│  │  - Error     │                                           │
│  │  - Auto-hide │                                           │
│  └──────────────┘                                           │
│                                                               │
├─────────────────────────────────────────────────────────────┤
│  SERVICE LAYER                                               │
│  ┌──────────────────────┐  ┌──────────────────────┐        │
│  │    api.js            │  │  authService.js      │        │
│  │  - Axios instance    │  │  - register()        │        │
│  │  - Token injection   │  │  - login()           │        │
│  │  - Error handling    │  │  - logout()          │        │
│  │  - Interceptors      │  │  - taskService()     │        │
│  └──────────────────────┘  └──────────────────────┘        │
│                                                               │
├─────────────────────────────────────────────────────────────┤
│  STATE MANAGEMENT                                            │
│  ┌──────────────────────────────────────────────────────┐  │
│  │ Local State (useState)                                │  │
│  │ • user (from localStorage)                            │  │
│  │ • tasks (fetched from API)                            │  │
│  │ • formData (user input)                               │  │
│  │ • loading states                                      │  │
│  │ • alerts                                              │  │
│  │                                                        │  │
│  │ Local Storage                                          │  │
│  │ • JWT token                                           │  │
│  │ • User information                                    │  │
│  └──────────────────────────────────────────────────────┘  │
│                                                               │
├─────────────────────────────────────────────────────────────┤
│  STYLING                                                     │
│  • App.css (Global styles)                                  │
│  • Responsive design (Mobile-first)                         │
│  • Component-specific styling (inline)                      │
│                                                               │
└──────────────────────────────────────────────────────────────┘
```

---

## Data Flow Diagrams

### Authentication Flow
```
USER                    FRONTEND              BACKEND             DATABASE
  │                       │                      │                    │
  ├─ Register ─────────▶  │                      │                    │
  │                       │                      │                    │
  │                       ├─ POST /register ──▶  │                    │
  │                       │                      ├─ Hash password     │
  │                       │                      ├─ Validate email    │
  │                       │                      │                    │
  │                       │                      ├─ Create user ────▶ │
  │                       │                      │                    │
  │                       │    Generate JWT      │◀─ User created ─── │
  │                       │◀─ Return token ────  │                    │
  │                       │                      │                    │
  │◀─ Show dashboard ──── │                      │                    │
  │   (token stored)      │                      │                    │
```

### Task CRUD Flow
```
USER                    FRONTEND              BACKEND             DATABASE
  │                       │                      │                    │
  ├─ Create Task ──────▶  │                      │                    │
  │                       │                      │                    │
  │                       ├─ Validate data       │                    │
  │                       │                      │                    │
  │                       ├─ POST /tasks ──────▶ │                    │
  │                       │  (with token)        │                    │
  │                       │                      ├─ Verify JWT        │
  │                       │                      ├─ Validate input    │
  │                       │                      │                    │
  │                       │                      ├─ Save task ──────▶ │
  │                       │                      │                    │
  │                       │◀─ Return task ────── │◀─ Task created ─── │
  │                       │                      │                    │
  │◀─ Show success ────── │                      │                    │
  │   Refresh list        │                      │                    │
  │                       │                      │                    │
  ├─ Read Tasks ──────▶  │                      │                    │
  │                       │                      │                    │
  │                       ├─ GET /tasks ──────▶  │                    │
  │                       │  (with filters)      │                    │
  │                       │                      ├─ Verify JWT        │
  │                       │                      │                    │
  │                       │                      ├─ Get user tasks ─▶ │
  │                       │                      │                    │
  │                       │◀─ Return tasks ────  │◀─ User tasks ───── │
  │                       │                      │                    │
  │◀─ Display tasks ────  │                      │                    │
```

---

## Database Schema Relationships

```
┌─────────────────────────────────────────────────────┐
│                    COLLECTIONS                       │
├─────────────────────────────────────────────────────┤
│                                                      │
│  USERS                                TASKS          │
│  ┌──────────────────────┐  ┌─────────────────────┐ │
│  │ _id (ObjectId)       │  │ _id (ObjectId)      │ │
│  │ name (String)        │  │ title (String)      │ │
│  │ email (String)*      │  │ description (Str)   │ │
│  │ password (Hashed)    │  │ status (Enum)*      │ │
│  │ role (Enum)*         │  │ priority (Enum)*    │ │
│  │ isActive (Boolean)   │  │ dueDate (Date)      │ │
│  │ createdAt (Date)     │  │ userId → User._id * │ │
│  │ updatedAt (Date)     │  │ createdBy (Str)     │ │
│  │                      │  │ createdAt (Date)    │ │
│  │ Indexes:             │  │ updatedAt (Date)    │ │
│  │ - email (unique)     │  │                     │ │
│  │ - role               │  │ Indexes:            │ │
│  │                      │  │ - userId (desc)     │ │
│  │                      │  │ - createdAt (desc)  │ │
│  │                      │  │ - status            │ │
│  │                      │  │ - priority          │ │
│  │                      │  │                     │ │
│  └──────────────────────┘  └─────────────────────┘ │
│           △                           △             │
│           │                           │             │
│           └─────────── ONE-TO-MANY ──┘             │
│         (One User has Many Tasks)                   │
│                                                      │
└─────────────────────────────────────────────────────┘
* Indexed fields for performance
```

---

## Request/Response Flow

### Register Request/Response

```
REQUEST:
POST /api/v1/auth/register
Content-Type: application/json

{
  "name": "John Doe",
  "email": "john@example.com",
  "password": "secure123"
}

PROCESSING:
1. Validation middleware validates input
2. Express-validator checks constraints
3. Check if email already exists
4. Hash password with bcryptjs
5. Save user to MongoDB
6. Generate JWT token

RESPONSE (201 Created):
{
  "success": true,
  "message": "User registered successfully",
  "token": "eyJhbGciOiJIUzI1NiIs...",
  "user": {
    "id": "507f1f77bcf86cd799439011",
    "name": "John Doe",
    "email": "john@example.com",
    "role": "user"
  }
}
```

### Protected API Request

```
REQUEST:
GET /api/v1/tasks
Authorization: Bearer eyJhbGciOiJIUzI1NiIs...
Content-Type: application/json

PROCESSING:
1. Auth middleware extracts token from header
2. Verify JWT signature and expiration
3. Decode token to get user ID and role
4. Authorization middleware checks role
5. Query database for user's tasks
6. Apply filters if provided
7. Return paginated results

RESPONSE (200 OK):
{
  "success": true,
  "total": 5,
  "pages": 1,
  "currentPage": 1,
  "tasks": [
    {
      "_id": "507f1f77bcf86cd799439012",
      "title": "Complete project",
      "status": "in-progress",
      "priority": "high",
      "dueDate": "2026-02-15",
      "createdAt": "2026-02-05T10:30:00Z"
    }
  ]
}
```

---

## Error Handling Flow

```
REQUEST RECEIVED
    │
    ├─ Input Validation
    │  ├─ Valid? ──────────────────┐
    │  └─ Invalid ──────────────────├─ 400 Bad Request
    │                              │
    ├─ Authentication Check
    │  ├─ Token present?
    │  │  ├─ No ─────────────────────├─ 401 Unauthorized
    │  │  └─ Yes
    │  ├─ Token valid?
    │  │  ├─ No ─────────────────────├─ 401 Unauthorized
    │  │  └─ Yes
    │  └─ Token expired?
    │     ├─ Yes ────────────────────├─ 401 Unauthorized
    │     └─ No
    │
    ├─ Authorization Check
    │  ├─ User has role?
    │  │  ├─ No ─────────────────────├─ 403 Forbidden
    │  │  └─ Yes
    │  └─ Resource owner?
    │     ├─ No ─────────────────────├─ 403 Forbidden
    │     └─ Yes
    │
    ├─ Database Operation
    │  ├─ Success? ──────────────────├─ 200/201/204 OK
    │  ├─ Not Found? ─────────────────├─ 404 Not Found
    │  ├─ Duplicate? ─────────────────├─ 400 Bad Request
    │  └─ Error? ────────────────────├─ 500 Server Error
    │
    └─ Error Handler Middleware
       ├─ Log error
       ├─ Format response
       └─ Send to client
```

---

## Security Architecture

```
┌────────────────────────────────────────────────────────┐
│            SECURITY LAYERS                              │
├────────────────────────────────────────────────────────┤
│                                                         │
│  LAYER 1: Network Security                             │
│  ├─ HTTPS/TLS encryption                              │
│  ├─ CORS policy enforcement                           │
│  └─ Rate limiting                                      │
│                                                         │
│  LAYER 2: Request Validation                           │
│  ├─ Input sanitization                                │
│  ├─ Type checking                                      │
│  ├─ Length constraints                                │
│  └─ Format validation                                  │
│                                                         │
│  LAYER 3: Authentication                              │
│  ├─ JWT token verification                            │
│  ├─ Token expiration check                            │
│  ├─ Password hashing (bcryptjs)                       │
│  └─ Secure comparison                                 │
│                                                         │
│  LAYER 4: Authorization                               │
│  ├─ Role checking                                     │
│  ├─ Resource ownership                                │
│  ├─ Permission validation                             │
│  └─ Scope limiting                                    │
│                                                         │
│  LAYER 5: Data Protection                             │
│  ├─ Encryption at rest                                │
│  ├─ Secure session storage                            │
│  ├─ Minimal data exposure                             │
│  └─ No sensitive data in logs                         │
│                                                         │
│  LAYER 6: Error Handling                              │
│  ├─ Generic error messages                            │
│  ├─ No stack trace exposure                           │
│  ├─ Logging for debugging                             │
│  └─ Graceful failure                                  │
│                                                         │
└────────────────────────────────────────────────────────┘
```

---

## Deployment Architecture

### Production Setup
```
┌─────────────────────────────────────────────────────────┐
│                LOAD BALANCER                             │
│         (Nginx / HAProxy / AWS ALB)                      │
└────────┬──────────────────────────────┬────────┬────────┘
         │                              │        │
    ┌────▼────┐  ┌────────┐  ┌────────┐│
    │Backend 1 │  │Backend 2│  │Backend 3││
    │(Node.js) │  │(Node.js)│  │(Node.js)││
    └────┬────┘  └───┬────┘  └───┬────┘│
         │           │           │     │
         └───────────┼───────────┘     │
                     │                 │
        ┌────────────▼──────────┐      │
        │   Database Pool       │      │
        │   (MongoDB Cluster)   │      │
        └───────────────────────┘      │
                                       │
        ┌──────────────────────────────┘
        │
    ┌───▼────────┐
    │ Redis Cache│  (Optional)
    └────────────┘
```

---

## Performance Optimization Flow

```
USER REQUEST
    │
    ├─ Check Redis Cache
    │  ├─ Cache Hit ──────────────────────┐
    │  │                                  │
    │  └─ Cache Miss                      │
    │     │                               │
    │     ├─ Database Query               │
    │     │  └─ Apply Indexes             │
    │     │                               │
    │     ├─ Process Data                 │
    │     │                               │
    │     ├─ Store in Cache               │
    │     │  └─ Set TTL                   │
    │     │                               │
    │     └─ Return Response ─────────────┤
    │                                     │
    └────────────────────────────────────▶ Send to Client
```

---

**Last Updated**: February 5, 2026  
**Architecture Version**: 1.0.0
