#!/bin/bash

# =============================================================================
# WALK EASY - DIRECTORY SETUP SCRIPT
# =============================================================================
# This script creates the basic directory structure for the Walk Easy project

echo "🚀 Setting up Walk Easy project directory structure..."

# Create main directories
echo "📁 Creating main directories..."
mkdir -p frontend/{public,src/{components/{common,forms,layout,ui},pages/{auth,booking,profile,services},hooks,store/slices,services,utils,types,styles,assets}}
mkdir -p mobile/{android,ios,src/{components,screens/{auth,booking,profile,services},navigation,store,services,utils,types,styles,assets},__tests__}
mkdir -p backend/{walk_easy,apps/{authentication,users,services,bookings,payments,reviews,notifications,partners,analytics},static,media,templates,tests,sql}
mkdir -p admin/{public,src/{components/{dashboard,tables,forms,charts},pages/{dashboard,users,services,bookings,partners,analytics},store,services,utils,types,styles}}
mkdir -p shared/src/{types,utils,enums,interfaces}
mkdir -p docs/{architecture,api,user-guides,technical}
mkdir -p scripts/{database,ci-cd,utilities}
mkdir -p infrastructure/{docker,nginx/{ssl},kubernetes,terraform,ci-cd,monitoring}

# Create essential files
echo "📄 Creating essential files..."

# Frontend files
touch frontend/public/{index.html,favicon.ico,manifest.json}
touch frontend/src/{index.tsx,App.tsx}
touch frontend/src/components/common/{Header.tsx,Footer.tsx,Navigation.tsx}
touch frontend/src/pages/auth/{Login.tsx,Register.tsx,ForgotPassword.tsx}
touch frontend/src/pages/booking/{BookingForm.tsx,BookingConfirmation.tsx,BookingHistory.tsx}
touch frontend/src/store/{index.ts,store.ts}
touch frontend/{tsconfig.json,Dockerfile,.eslintrc.js,.prettierrc}

# Mobile files
touch mobile/src/{App.tsx}
touch mobile/src/screens/auth/{LoginScreen.tsx,RegisterScreen.tsx}
touch mobile/src/screens/booking/{BookingScreen.tsx,BookingHistoryScreen.tsx}
touch mobile/{tsconfig.json,Dockerfile,metro.config.js,babel.config.js}

# Backend files
touch backend/{manage.py,pytest.ini,Dockerfile}
touch backend/walk_easy/{__init__.py,settings.py,urls.py,wsgi.py,asgi.py}
touch backend/apps/authentication/{__init__.py,models.py,views.py,serializers.py,urls.py}
touch backend/apps/users/{__init__.py,models.py,views.py,serializers.py,urls.py}
touch backend/apps/services/{__init__.py,models.py,views.py,serializers.py,urls.py}
touch backend/apps/bookings/{__init__.py,models.py,views.py,serializers.py,urls.py}
touch backend/apps/payments/{__init__.py,models.py,views.py,serializers.py,urls.py}

# Admin files
touch admin/public/{index.html,favicon.ico}
touch admin/src/{index.tsx,App.tsx}
touch admin/src/pages/dashboard/{Dashboard.tsx,Analytics.tsx}
touch admin/src/pages/users/{UserList.tsx,UserDetail.tsx}
touch admin/{tsconfig.json,Dockerfile}

# Shared files
touch shared/src/types/{user.types.ts,service.types.ts,booking.types.ts,api.types.ts}
touch shared/src/utils/{validation.ts,formatting.ts,constants.ts}
touch shared/{package.json,tsconfig.json}

# Documentation files
touch docs/{API_DOCUMENTATION.md,DEPLOYMENT_GUIDE.md,CONTRIBUTING.md}

# Scripts
touch scripts/{setup.sh,build.sh,deploy.sh,test.sh}
touch scripts/database/{migrate.sh,seed.sh,backup.sh}

# Infrastructure files
touch infrastructure/docker/{Dockerfile.frontend,Dockerfile.backend,Dockerfile.admin}
touch infrastructure/nginx/nginx.conf
touch infrastructure/kubernetes/{deployment.yaml,service.yaml,ingress.yaml}

# Create .gitkeep files for empty directories that should be tracked
find . -type d -empty -exec touch {}/.gitkeep \;

echo "✅ Directory structure created successfully!"
echo ""
echo "📋 Next steps:"
echo "1. Review the created structure"
echo "2. Install dependencies: npm run setup"
echo "3. Configure environment variables: cp .env.example .env"
echo "4. Start development: npm run dev"
echo ""
echo "📚 For detailed setup instructions, see docs/DEVELOPMENT_SETUP.md"
