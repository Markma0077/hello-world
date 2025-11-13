# Mono-Repo Project

A monorepo containing backend, frontend, documentation, and infrastructure components.

## 📁 Repository Structure

```
.
├── backend/           # Backend services and API
├── frontend/          # Frontend applications
├── docs/              # Project documentation
├── infrastructure/    # Infrastructure as code and deployment configs
├── scripts/           # Utility scripts and automation
├── .github/           # GitHub workflows and templates
├── .env.example       # Environment variables template
├── .gitignore         # Git ignore rules
├── Makefile           # Common commands and tasks
└── README.md          # This file
```

## 🚀 Quick Start

### Prerequisites

- Git
- Node.js (for frontend development)
- Python/Go/Java (depending on backend stack)
- Docker (optional, for containerized development)

### Setup

1. Clone the repository:
   ```bash
   git clone <repository-url>
   cd <repository-name>
   ```

2. Copy environment configuration:
   ```bash
   cp .env.example .env
   ```

3. Install dependencies:
   ```bash
   # Install all dependencies
   make install
   
   # Or install individual components
   make install-backend
   make install-frontend
   ```

4. Start development servers:
   ```bash
   # Start all services
   make dev
   
   # Or start individual services
   make dev-backend
   make dev-frontend
   ```

## 🛠️ Development Workflow

### Common Commands

Use the Makefile for common tasks:

```bash
make help           # Show all available commands
make install        # Install all dependencies
make dev           # Start all development servers
make test          # Run all tests
make lint          # Run linting for all components
make build         # Build all components
make clean         # Clean build artifacts
```

### Pre-commit Hooks

This repository uses pre-commit hooks to ensure code quality:

- **Formatting**: Automatic code formatting
- **Linting**: Code quality checks
- **Testing**: Run tests before committing

The hooks will automatically run when you make a commit. To install them manually:

```bash
make install-hooks
```

## 📚 Component Overview

### Backend
Located in `/backend/`, contains:
- API services
- Business logic
- Database models and migrations
- Backend-specific tests

### Frontend
Located in `/frontend/`, contains:
- Web applications
- UI components
- Frontend-specific tests
- Static assets

### Documentation
Located in `/docs/`, contains:
- API documentation
- Architecture decisions
- Development guides
- User documentation

### Infrastructure
Located in `/infrastructure/`, contains:
- Docker configurations
- CI/CD pipelines
- Cloud infrastructure definitions
- Deployment scripts

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch: `git checkout -b feature/amazing-feature`
3. Make your changes
4. Run tests and linting: `make test lint`
5. Commit your changes: `git commit -m 'Add amazing feature'`
6. Push to the branch: `git push origin feature/amazing-feature`
7. Open a Pull Request

### Code Style

- Follow existing code conventions in each component
- Use meaningful commit messages
- Write tests for new features
- Update documentation as needed

## 📄 License

[Add your license information here]

## 🆘 Support

For questions or support:
- Check the documentation in `/docs/`
- Open an issue in the repository
- Contact the development team

---

This repository follows [GitHub Flow](https://guides.github.com/introduction/flow/) for development workflow.
