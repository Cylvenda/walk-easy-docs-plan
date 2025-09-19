# 🚀 Walk Easy - Development Setup Guide

This guide will help you set up the Walk Easy development environment on your local machine.

## 📋 Prerequisites

Before you begin, ensure you have the following installed on your system:

### Required Software

1. **Node.js** (v18.0.0 or higher)
   ```bash
   # Check version
   node --version
   npm --version
   
   # Install via nvm (recommended)
   curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash
   nvm install 18
   nvm use 18
   ```

2. **Python** (v3.9 or higher)
   ```bash
   # Check version
   python3 --version
   pip3 --version
   
   # Install via pyenv (recommended)
   curl https://pyenv.run | bash
   pyenv install 3.11.0
   pyenv global 3.11.0
   ```

3. **PostgreSQL** (v13 or higher)
   ```bash
   # Ubuntu/Debian
   sudo apt update
   sudo apt install postgresql postgresql-contrib
   
   # macOS
   brew install postgresql
   brew services start postgresql
   
   # Windows
   # Download from https://www.postgresql.org/download/windows/
   ```

4. **Redis** (v6 or higher)
   ```bash
   # Ubuntu/Debian
   sudo apt install redis-server
   
   # macOS
   brew install redis
   brew services start redis
   
   # Windows
   # Download from https://github.com/microsoftarchive/redis/releases
   ```

5. **Git**
   ```bash
   # Check version
   git --version
   
   # Install if needed
   # Ubuntu/Debian: sudo apt install git
   # macOS: brew install git
   # Windows: https://git-scm.com/download/win
   ```

### Optional but Recommended

6. **Docker & Docker Compose**
   ```bash
   # Install Docker Desktop from https://www.docker.com/products/docker-desktop
   # Or install via package manager
   
   # Check installation
   docker --version
   docker-compose --version
   ```

7. **VS Code** with recommended extensions:
   - Python
   - ES7+ React/Redux/React-Native snippets
   - TypeScript and JavaScript Language Features
   - Prettier - Code formatter
   - ESLint
   - Django
   - Docker

## 🛠️ Project Setup

### 1. Clone the Repository

```bash
git clone <your-repository-url>
cd walk-easy
```

### 2. Environment Configuration

```bash
# Copy environment template
cp .env.example .env

# Edit the .env file with your configuration
nano .env  # or use your preferred editor
```

**Important Environment Variables to Configure:**

```bash
# Database
DB_HOST=localhost
DB_PORT=5432
DB_NAME=walk_easy_db
DB_USER=walk_easy_user
DB_PASSWORD=your_secure_password

# Redis
REDIS_URL=redis://localhost:6379/0

# Django
DJANGO_SECRET_KEY=your-super-secret-django-key
JWT_SECRET=your-jwt-secret-key

# Google Maps (get from Google Cloud Console)
GOOGLE_MAPS_API_KEY=your_google_maps_api_key

# Stripe (get from Stripe Dashboard)
STRIPE_PUBLISHABLE_KEY=pk_test_your_stripe_key
STRIPE_SECRET_KEY=sk_test_your_stripe_secret
```

### 3. Database Setup

```bash
# Create PostgreSQL database and user
sudo -u postgres psql

# In PostgreSQL shell:
CREATE DATABASE walk_easy_db;
CREATE USER walk_easy_user WITH PASSWORD 'your_secure_password';
GRANT ALL PRIVILEGES ON DATABASE walk_easy_db TO walk_easy_user;
ALTER USER walk_easy_user CREATEDB;
\q
```

### 4. Install Dependencies

#### Option A: Using Docker (Recommended for beginners)

```bash
# Build and start all services
docker-compose up --build

# The application will be available at:
# Frontend: http://localhost:3000
# Backend API: http://localhost:8000
# Admin Dashboard: http://localhost:3001
```

#### Option B: Manual Setup

```bash
# Install root dependencies
npm install

# Install frontend dependencies
cd frontend
npm install
cd ..

# Install admin dependencies
cd admin
npm install
cd ..

# Install mobile dependencies (if developing mobile)
cd mobile
npm install
cd ..

# Install backend dependencies
cd backend
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate
pip install -r requirements.txt
cd ..
```

### 5. Database Migration (Manual Setup Only)

```bash
cd backend
source venv/bin/activate  # On Windows: venv\Scripts\activate

# Run migrations
python manage.py makemigrations
python manage.py migrate

# Create superuser
python manage.py createsuperuser

# Load initial data (optional)
python manage.py loaddata fixtures/initial_data.json
```

### 6. Start Development Servers (Manual Setup)

Open multiple terminal windows/tabs:

**Terminal 1 - Backend:**
```bash
cd backend
source venv/bin/activate
python manage.py runserver 8000
```

**Terminal 2 - Frontend:**
```bash
cd frontend
npm start
```

**Terminal 3 - Admin Dashboard:**
```bash
cd admin
npm start
```

**Terminal 4 - Mobile (optional):**
```bash
cd mobile
npm start
```

## 🧪 Testing the Setup

### 1. Backend API Test
```bash
# Test API endpoint
curl http://localhost:8000/api/health/

# Expected response:
# {"status": "healthy", "timestamp": "2023-11-18T10:30:00Z"}
```

### 2. Frontend Test
- Open http://localhost:3000
- You should see the Walk Easy homepage

### 3. Admin Dashboard Test
- Open http://localhost:3001
- You should see the admin login page

### 4. Database Test
```bash
cd backend
source venv/bin/activate
python manage.py shell

# In Django shell:
from django.contrib.auth.models import User
print(User.objects.count())
```

## 🔧 Development Workflow

### Daily Development

1. **Start your development environment:**
   ```bash
   # With Docker
   docker-compose up
   
   # Or manually
   npm run dev
   ```

2. **Make changes to your code**

3. **Run tests:**
   ```bash
   # Run all tests
   npm test
   
   # Run specific tests
   cd backend && python manage.py test
   cd frontend && npm test
   ```

4. **Commit your changes:**
   ```bash
   git add .
   git commit -m "feat: add new feature"
   git push origin feature-branch
   ```

### Code Quality

```bash
# Format code
npm run format

# Lint code
npm run lint

# Type check (TypeScript)
cd frontend && npm run type-check
```

## 📱 Mobile Development Setup

### React Native Setup

1. **Install React Native CLI:**
   ```bash
   npm install -g @react-native-community/cli
   ```

2. **Android Development:**
   - Install Android Studio
   - Set up Android SDK
   - Create Android Virtual Device (AVD)

3. **iOS Development (macOS only):**
   - Install Xcode from App Store
   - Install Xcode Command Line Tools
   - Install CocoaPods: `sudo gem install cocoapods`

4. **Run Mobile App:**
   ```bash
   cd mobile
   
   # For Android
   npm run android
   
   # For iOS (macOS only)
   npm run ios
   ```

## 🐛 Troubleshooting

### Common Issues

1. **Port already in use:**
   ```bash
   # Find process using port
   lsof -i :3000
   
   # Kill process
   kill -9 <PID>
   ```

2. **Database connection error:**
   ```bash
   # Check PostgreSQL status
   sudo systemctl status postgresql
   
   # Restart PostgreSQL
   sudo systemctl restart postgresql
   ```

3. **Redis connection error:**
   ```bash
   # Check Redis status
   redis-cli ping
   
   # Should return: PONG
   ```

4. **Python virtual environment issues:**
   ```bash
   # Recreate virtual environment
   cd backend
   rm -rf venv
   python -m venv venv
   source venv/bin/activate
   pip install -r requirements.txt
   ```

5. **Node modules issues:**
   ```bash
   # Clear npm cache and reinstall
   rm -rf node_modules package-lock.json
   npm cache clean --force
   npm install
   ```

### Getting Help

1. **Check the logs:**
   ```bash
   # Docker logs
   docker-compose logs backend
   docker-compose logs frontend
   
   # Manual setup logs
   # Check terminal outputs for error messages
   ```

2. **Database debugging:**
   ```bash
   cd backend
   python manage.py dbshell
   ```

3. **API debugging:**
   - Use Django Debug Toolbar (enabled in development)
   - Check Django admin at http://localhost:8000/admin/
   - Use API documentation at http://localhost:8000/api/docs/

## 🚀 Next Steps

Once your development environment is set up:

1. **Explore the codebase:**
   - Read the [Project Structure](PROJECT_STRUCTURE.md) documentation
   - Check out the API documentation
   - Review the component architecture

2. **Start developing:**
   - Pick a task from the project board
   - Create a feature branch
   - Implement your changes
   - Write tests
   - Submit a pull request

3. **Learn the stack:**
   - Django REST Framework documentation
   - React and TypeScript best practices
   - Material-UI component library
   - Redux Toolkit for state management

## 📚 Additional Resources

- [Django Documentation](https://docs.djangoproject.com/)
- [React Documentation](https://reactjs.org/docs/)
- [TypeScript Handbook](https://www.typescriptlang.org/docs/)
- [Material-UI Documentation](https://mui.com/)
- [React Native Documentation](https://reactnative.dev/docs/getting-started)

---

**Happy coding! 🎉**

If you encounter any issues not covered in this guide, please create an issue in the project repository or reach out to the development team.
