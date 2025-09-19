# 🏗️ Walk Easy - System Architecture

## 📊 High-Level Architecture Diagram

```mermaid
graph TB
    %% User Interfaces
    subgraph "Client Applications"
        WEB[🌐 Web App<br/>React/Next.js]
        MOBILE[📱 Mobile App<br/>React Native]
        ADMIN[👨‍💼 Admin Dashboard<br/>React]
    end

    %% API Gateway
    subgraph "API Layer"
        API[🔌 REST API<br/>Django REST Framework]
        WS[⚡ WebSocket<br/>Real-time Updates]
    end

    %% Core Services
    subgraph "Backend Services"
        AUTH[🔐 Authentication<br/>JWT + OAuth]
        USER[👤 User Management]
        SERVICE[🛠️ Service Management]
        BOOKING[📅 Booking System]
        PAYMENT[💳 Payment Processing]
        REVIEW[⭐ Review System]
        NOTIFY[🔔 Notifications]
        PARTNER[🤝 Partner Management]
        ANALYTICS[📊 Analytics]
    end

    %% Data Layer
    subgraph "Data Storage"
        POSTGRES[(🐘 PostgreSQL<br/>Primary Database)]
        REDIS[(⚡ Redis<br/>Cache & Sessions)]
        S3[(☁️ AWS S3<br/>File Storage)]
    end

    %% External Services
    subgraph "Third-Party Services"
        STRIPE[💳 Stripe<br/>Payments]
        GMAPS[🗺️ Google Maps<br/>Location Services]
        FIREBASE[🔥 Firebase<br/>Push Notifications]
        EMAIL[📧 Email Service<br/>SendGrid/SES]
        SMS[📱 SMS Service<br/>Twilio]
    end

    %% Infrastructure
    subgraph "Infrastructure"
        DOCKER[🐳 Docker<br/>Containerization]
        NGINX[⚡ Nginx<br/>Load Balancer]
        CDN[🌐 CDN<br/>Content Delivery]
    end

    %% Connections
    WEB --> API
    MOBILE --> API
    ADMIN --> API
    
    API --> AUTH
    API --> USER
    API --> SERVICE
    API --> BOOKING
    API --> PAYMENT
    API --> REVIEW
    API --> NOTIFY
    API --> PARTNER
    API --> ANALYTICS
    
    WS --> WEB
    WS --> MOBILE
    WS --> ADMIN
    
    AUTH --> POSTGRES
    USER --> POSTGRES
    SERVICE --> POSTGRES
    BOOKING --> POSTGRES
    PAYMENT --> POSTGRES
    REVIEW --> POSTGRES
    PARTNER --> POSTGRES
    ANALYTICS --> POSTGRES
    
    API --> REDIS
    WS --> REDIS
    
    SERVICE --> S3
    USER --> S3
    
    PAYMENT --> STRIPE
    SERVICE --> GMAPS
    NOTIFY --> FIREBASE
    NOTIFY --> EMAIL
    NOTIFY --> SMS
    
    NGINX --> WEB
    NGINX --> ADMIN
    CDN --> S3
```

## 🔄 Data Flow Diagrams

### Customer Booking Flow

```mermaid
sequenceDiagram
    participant C as Customer
    participant W as Web/Mobile App
    participant A as API Gateway
    participant B as Booking Service
    participant P as Payment Service
    participant N as Notification Service
    participant D as Database

    C->>W: Search for services
    W->>A: GET /api/services
    A->>B: Query available services
    B->>D: Fetch services data
    D-->>B: Return services
    B-->>A: Services list
    A-->>W: Services response
    W-->>C: Display services

    C->>W: Select service & book
    W->>A: POST /api/bookings
    A->>B: Create booking
    B->>D: Save booking
    B->>P: Process payment
    P->>D: Save payment record
    P-->>B: Payment confirmation
    B->>N: Send notifications
    N->>C: Booking confirmation
    B-->>A: Booking created
    A-->>W: Success response
    W-->>C: Booking confirmed
```

### Partner Registration Flow

```mermaid
sequenceDiagram
    participant P as Partner Company
    participant W as Web App
    participant A as API Gateway
    participant PA as Partner Service
    participant AD as Admin
    participant N as Notification Service
    participant D as Database

    P->>W: Register as partner
    W->>A: POST /api/partners/register
    A->>PA: Create partner application
    PA->>D: Save application
    PA->>N: Notify admin
    N->>AD: New partner application
    PA-->>A: Application submitted
    A-->>W: Success response
    W-->>P: Application received

    AD->>A: Review application
    A->>PA: Approve/Reject
    PA->>D: Update status
    PA->>N: Notify partner
    N->>P: Application status
```

## 🏛️ System Components

### Frontend Architecture

```mermaid
graph TD
    subgraph "React Web Application"
        PAGES[📄 Pages<br/>Auth, Booking, Profile]
        COMPONENTS[🧩 Components<br/>UI, Forms, Layout]
        STORE[🗄️ Redux Store<br/>State Management]
        SERVICES[🔌 API Services<br/>Axios HTTP Client]
        HOOKS[🪝 Custom Hooks<br/>Business Logic]
        UTILS[🛠️ Utilities<br/>Helpers, Validation]
    end

    PAGES --> COMPONENTS
    PAGES --> HOOKS
    HOOKS --> STORE
    HOOKS --> SERVICES
    COMPONENTS --> UTILS
    SERVICES --> UTILS
```

### Backend Architecture

```mermaid
graph TD
    subgraph "Django Backend"
        URLS[🛣️ URL Routing<br/>API Endpoints]
        VIEWS[👁️ Views<br/>Request Handlers]
        SERIALIZERS[📝 Serializers<br/>Data Validation]
        MODELS[🗃️ Models<br/>Database Schema]
        MIDDLEWARE[⚙️ Middleware<br/>Auth, CORS, etc.]
        TASKS[⚡ Celery Tasks<br/>Background Jobs]
    end

    URLS --> VIEWS
    VIEWS --> SERIALIZERS
    SERIALIZERS --> MODELS
    VIEWS --> TASKS
    MIDDLEWARE --> VIEWS
```

## 🔐 Security Architecture

```mermaid
graph TB
    subgraph "Security Layers"
        HTTPS[🔒 HTTPS/TLS<br/>Transport Security]
        JWT[🎫 JWT Tokens<br/>Authentication]
        OAUTH[🔑 OAuth 2.0<br/>Social Login]
        RBAC[👮 Role-Based Access<br/>Authorization]
        RATE[⏱️ Rate Limiting<br/>API Protection]
        CORS[🌐 CORS Policy<br/>Cross-Origin Security]
        CSRF[🛡️ CSRF Protection<br/>Request Validation]
        SQL[💉 SQL Injection<br/>Prevention]
    end

    HTTPS --> JWT
    JWT --> OAUTH
    OAUTH --> RBAC
    RBAC --> RATE
    RATE --> CORS
    CORS --> CSRF
    CSRF --> SQL
```

## 📊 Database Schema Overview

```mermaid
erDiagram
    USER {
        uuid id PK
        string email
        string phone
        string first_name
        string last_name
        enum user_type
        datetime created_at
        datetime updated_at
    }

    PARTNER_COMPANY {
        uuid id PK
        string name
        string description
        string contact_email
        string contact_phone
        enum status
        datetime created_at
    }

    SERVICE {
        uuid id PK
        uuid provider_id FK
        string name
        text description
        decimal base_price
        enum category
        boolean is_active
        datetime created_at
    }

    BOOKING {
        uuid id PK
        uuid customer_id FK
        uuid service_id FK
        datetime booking_date
        enum status
        decimal total_amount
        text special_instructions
        datetime created_at
    }

    PAYMENT {
        uuid id PK
        uuid booking_id FK
        decimal amount
        string payment_method
        string transaction_id
        enum status
        datetime created_at
    }

    REVIEW {
        uuid id PK
        uuid booking_id FK
        uuid customer_id FK
        integer rating
        text comment
        datetime created_at
    }

    USER ||--o{ BOOKING : "creates"
    PARTNER_COMPANY ||--o{ SERVICE : "provides"
    SERVICE ||--o{ BOOKING : "booked_as"
    BOOKING ||--|| PAYMENT : "has"
    BOOKING ||--o| REVIEW : "reviewed_by"
    USER ||--o{ REVIEW : "writes"
```

## 🚀 Deployment Architecture

```mermaid
graph TB
    subgraph "Production Environment"
        subgraph "Load Balancer"
            LB[⚖️ Application Load Balancer]
        end
        
        subgraph "Web Tier"
            WEB1[🌐 Web Server 1<br/>Nginx + React]
            WEB2[🌐 Web Server 2<br/>Nginx + React]
        end
        
        subgraph "Application Tier"
            APP1[🔧 App Server 1<br/>Django + Gunicorn]
            APP2[🔧 App Server 2<br/>Django + Gunicorn]
        end
        
        subgraph "Database Tier"
            MASTER[(🐘 PostgreSQL Master)]
            REPLICA[(🐘 PostgreSQL Replica)]
            REDIS_CLUSTER[(⚡ Redis Cluster)]
        end
        
        subgraph "Storage & CDN"
            S3_BUCKET[☁️ AWS S3 Bucket]
            CLOUDFRONT[🌐 CloudFront CDN]
        end
    end

    LB --> WEB1
    LB --> WEB2
    WEB1 --> APP1
    WEB2 --> APP2
    APP1 --> MASTER
    APP2 --> MASTER
    APP1 --> REPLICA
    APP2 --> REPLICA
    APP1 --> REDIS_CLUSTER
    APP2 --> REDIS_CLUSTER
    APP1 --> S3_BUCKET
    APP2 --> S3_BUCKET
    CLOUDFRONT --> S3_BUCKET
```

## 🔄 CI/CD Pipeline

```mermaid
graph LR
    subgraph "Development"
        DEV[👨‍💻 Developer<br/>Code Changes]
        GIT[📝 Git Repository<br/>Version Control]
    end

    subgraph "CI/CD Pipeline"
        BUILD[🔨 Build<br/>Docker Images]
        TEST[🧪 Test<br/>Unit & Integration]
        SECURITY[🔒 Security<br/>Vulnerability Scan]
        DEPLOY[🚀 Deploy<br/>Staging/Production]
    end

    subgraph "Environments"
        STAGING[🎭 Staging<br/>Environment]
        PROD[🏭 Production<br/>Environment]
    end

    DEV --> GIT
    GIT --> BUILD
    BUILD --> TEST
    TEST --> SECURITY
    SECURITY --> DEPLOY
    DEPLOY --> STAGING
    STAGING --> PROD
```

## 📊 Monitoring & Observability

```mermaid
graph TB
    subgraph "Application Monitoring"
        LOGS[📋 Application Logs<br/>Centralized Logging]
        METRICS[📊 System Metrics<br/>Performance Data]
        TRACES[🔍 Distributed Tracing<br/>Request Flow]
        ALERTS[🚨 Alerting<br/>Incident Response]
    end

    subgraph "Tools"
        PROMETHEUS[📊 Prometheus<br/>Metrics Collection]
        GRAFANA[📈 Grafana<br/>Visualization]
        SENTRY[🐛 Sentry<br/>Error Tracking]
        ELASTIC[🔍 ELK Stack<br/>Log Analysis]
    end

    LOGS --> ELASTIC
    METRICS --> PROMETHEUS
    PROMETHEUS --> GRAFANA
    TRACES --> SENTRY
    ALERTS --> GRAFANA
```

This architecture provides a scalable, secure, and maintainable foundation for the Walk Easy platform, supporting growth from MVP to enterprise-level application with proper separation of concerns, fault tolerance, and monitoring capabilities.
