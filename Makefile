.PHONY: help install install-hooks install-backend install-frontend dev dev-backend dev-frontend test test-backend test-frontend lint lint-backend lint-frontend build build-backend build-frontend clean clean-backend clean-frontend format format-backend format-frontend check check-all

# Default target
help:
	@echo "Available commands:"
	@echo "  install           Install all dependencies"
	@echo "  install-hooks     Install pre-commit hooks"
	@echo "  install-backend   Install backend dependencies"
	@echo "  install-frontend  Install frontend dependencies"
	@echo ""
	@echo "  dev               Start all development servers"
	@echo "  dev-backend       Start backend development server"
	@echo "  dev-frontend      Start frontend development server"
	@echo ""
	@echo "  test              Run all tests"
	@echo "  test-backend      Run backend tests"
	@echo "  test-frontend     Run frontend tests"
	@echo ""
	@echo "  lint              Run linting for all components"
	@echo "  lint-backend      Run backend linting"
	@echo "  lint-frontend     Run frontend linting"
	@echo ""
	@echo "  format            Format all code"
	@echo "  format-backend    Format backend code"
	@echo "  format-frontend   Format frontend code"
	@echo ""
	@echo "  build             Build all components"
	@echo "  build-backend     Build backend"
	@echo "  build-frontend    Build frontend"
	@echo ""
	@echo "  clean             Clean all build artifacts"
	@echo "  clean-backend     Clean backend artifacts"
	@echo "  clean-frontend    Clean frontend artifacts"
	@echo ""
	@echo "  check             Run all checks (lint, test, build)"
	@echo "  check-all         Comprehensive checks including security"

# Installation
install: install-backend install-frontend
	@echo "✅ All dependencies installed"

install-hooks:
	@echo "🔧 Installing pre-commit hooks..."
	@if [ -f ".pre-commit-config.yaml" ]; then \
		pre-commit install; \
		pre-commit install --hook-type commit-msg; \
	else \
		echo "⚠️  .pre-commit-config.yaml not found"; \
	fi

install-backend:
	@echo "📦 Installing backend dependencies..."
	@if [ -d "backend" ]; then \
		cd backend && \
		if [ -f "package.json" ]; then npm install; \
		elif [ -f "requirements.txt" ]; then pip install -r requirements.txt; \
		elif [ -f "go.mod" ]; then go mod download; \
		elif [ -f "pom.xml" ]; then mvn install; \
		elif [ -f "build.gradle" ]; then ./gradlew build; \
		else echo "⚠️  No recognized backend package manager found"; \
		fi; \
	else \
		echo "⚠️  Backend directory not found"; \
	fi

install-frontend:
	@echo "📦 Installing frontend dependencies..."
	@if [ -d "frontend" ]; then \
		cd frontend && \
		if [ -f "package.json" ]; then npm install; \
		elif [ -f "yarn.lock" ]; then yarn install; \
		elif [ -f "pnpm-lock.yaml" ]; then pnpm install; \
		else echo "⚠️  No recognized frontend package manager found"; \
		fi; \
	else \
		echo "⚠️  Frontend directory not found"; \
	fi

# Development
dev: dev-backend dev-frontend
	@echo "🚀 All development servers started"

dev-backend:
	@echo "🔧 Starting backend development server..."
	@if [ -d "backend" ]; then \
		cd backend && \
		if [ -f "package.json" ]; then npm run dev; \
		elif [ -f "manage.py" ]; then python manage.py runserver; \
		elif [ -f "main.go" ]; then go run .; \
		elif [ -f "pom.xml" ]; then mvn spring-boot:run; \
		else echo "⚠️  No recognized backend development command found"; \
		fi; \
	else \
		echo "⚠️  Backend directory not found"; \
	fi

dev-frontend:
	@echo "🎨 Starting frontend development server..."
	@if [ -d "frontend" ]; then \
		cd frontend && \
		if [ -f "package.json" ]; then npm run dev; \
		elif [ -f "yarn.lock" ]; then yarn dev; \
		elif [ -f "pnpm-lock.yaml" ]; then pnpm dev; \
		else echo "⚠️  No recognized frontend development command found"; \
		fi; \
	else \
		echo "⚠️  Frontend directory not found"; \
	fi

# Testing
test: test-backend test-frontend
	@echo "✅ All tests completed"

test-backend:
	@echo "🧪 Running backend tests..."
	@if [ -d "backend" ]; then \
		cd backend && \
		if [ -f "package.json" ]; then npm test; \
		elif [ -f "manage.py" ]; then python manage.py test; \
		elif [ -f "go.mod" ]; then go test ./...; \
		elif [ -f "pom.xml" ]; then mvn test; \
		else echo "⚠️  No recognized backend test command found"; \
		fi; \
	else \
		echo "⚠️  Backend directory not found"; \
	fi

test-frontend:
	@echo "🧪 Running frontend tests..."
	@if [ -d "frontend" ]; then \
		cd frontend && \
		if [ -f "package.json" ]; then npm test; \
		elif [ -f "yarn.lock" ]; then yarn test; \
		elif [ -f "pnpm-lock.yaml" ]; then pnpm test; \
		else echo "⚠️  No recognized frontend test command found"; \
		fi; \
	else \
		echo "⚠️  Frontend directory not found"; \
	fi

# Linting
lint: lint-backend lint-frontend
	@echo "✅ All linting completed"

lint-backend:
	@echo "🔍 Running backend linting..."
	@if [ -d "backend" ]; then \
		cd backend && \
		if [ -f "package.json" ]; then npm run lint; \
		elif [ -f "requirements.txt" ]; then flake8 . || pylint . || echo "⚠️  No Python linter found"; \
		elif [ -f "go.mod" ]; then go vet ./... && go fmt ./...; \
		elif [ -f "pom.xml" ]; then mvn checkstyle:check; \
		else echo "⚠️  No recognized backend linting command found"; \
		fi; \
	else \
		echo "⚠️  Backend directory not found"; \
	fi

lint-frontend:
	@echo "🔍 Running frontend linting..."
	@if [ -d "frontend" ]; then \
		cd frontend && \
		if [ -f "package.json" ]; then npm run lint; \
		elif [ -f "yarn.lock" ]; then yarn lint; \
		elif [ -f "pnpm-lock.yaml" ]; then pnpm lint; \
		else echo "⚠️  No recognized frontend linting command found"; \
		fi; \
	else \
		echo "⚠️  Frontend directory not found"; \
	fi

# Formatting
format: format-backend format-frontend
	@echo "✨ All code formatted"

format-backend:
	@echo "🎨 Formatting backend code..."
	@if [ -d "backend" ]; then \
		cd backend && \
		if [ -f "package.json" ]; then npm run format; \
		elif [ -f "requirements.txt" ]; then black . || autopep8 --in-place --recursive .; \
		elif [ -f "go.mod" ]; then go fmt ./...; \
		else echo "⚠️  No recognized backend formatting command found"; \
		fi; \
	else \
		echo "⚠️  Backend directory not found"; \
	fi

format-frontend:
	@echo "🎨 Formatting frontend code..."
	@if [ -d "frontend" ]; then \
		cd frontend && \
		if [ -f "package.json" ]; then npm run format; \
		elif [ -f "yarn.lock" ]; then yarn format; \
		elif [ -f "pnpm-lock.yaml" ]; then pnpm format; \
		else echo "⚠️  No recognized frontend formatting command found"; \
		fi; \
	else \
		echo "⚠️  Frontend directory not found"; \
	fi

# Building
build: build-backend build-frontend
	@echo "🏗️ All components built"

build-backend:
	@echo "🔨 Building backend..."
	@if [ -d "backend" ]; then \
		cd backend && \
		if [ -f "package.json" ]; then npm run build; \
		elif [ -f "requirements.txt" ]; then python -m build; \
		elif [ -f "go.mod" ]; then go build -o bin/app .; \
		elif [ -f "pom.xml" ]; then mvn package; \
		else echo "⚠️  No recognized backend build command found"; \
		fi; \
	else \
		echo "⚠️  Backend directory not found"; \
	fi

build-frontend:
	@echo "🔨 Building frontend..."
	@if [ -d "frontend" ]; then \
		cd frontend && \
		if [ -f "package.json" ]; then npm run build; \
		elif [ -f "yarn.lock" ]; then yarn build; \
		elif [ -f "pnpm-lock.yaml" ]; then pnpm build; \
		else echo "⚠️  No recognized frontend build command found"; \
		fi; \
	else \
		echo "⚠️  Frontend directory not found"; \
	fi

# Cleaning
clean: clean-backend clean-frontend
	@echo "🧹 All artifacts cleaned"

clean-backend:
	@echo "🧹 Cleaning backend artifacts..."
	@if [ -d "backend" ]; then \
		cd backend && \
		rm -rf dist/ build/ target/ bin/ __pycache__/ *.pyc .pytest_cache/ coverage/ .coverage; \
	fi

clean-frontend:
	@echo "🧹 Cleaning frontend artifacts..."
	@if [ -d "frontend" ]; then \
		cd frontend && \
		rm -rf dist/ build/ .next/ out/ node_modules/.cache/; \
	fi

# Quality checks
check: lint test build
	@echo "✅ All quality checks passed"

check-all: check
	@echo "🔒 Running security checks..."
	@if [ -d "backend" ] && [ -f "backend/package.json" ]; then cd backend && npm audit; fi
	@if [ -d "frontend" ] && [ -f "frontend/package.json" ]; then cd frontend && npm audit; fi
	@echo "✅ All checks completed"
