# Scripts

Utility scripts and automation tools for development, deployment, and maintenance.

## 📁 Structure

```
scripts/
├── setup/            # Environment setup scripts
├── development/      # Development utility scripts
├── deployment/       # Deployment automation scripts
├── maintenance/      # Maintenance and cleanup scripts
├── monitoring/       # Monitoring and health check scripts
└── README.md         # This file
```

## 🚀 Setup Scripts

### Initial Setup
```bash
# First-time environment setup
./scripts/setup/bootstrap.sh

# Install all dependencies
./scripts/setup/install-dependencies.sh

# Configure development environment
./scripts/setup/configure-dev.sh
```

## 🛠️ Development Scripts

### Database Management
```bash
# Reset database
./scripts/development/reset-db.sh

# Run migrations
./scripts/development/migrate.sh

# Seed database with sample data
./scripts/development/seed-db.sh
```

### Local Services
```bash
# Start all local services
./scripts/development/start-services.sh

# Stop all local services
./scripts/development/stop-services.sh

# Restart services
./scripts/development/restart-services.sh
```

## 🚀 Deployment Scripts

### Application Deployment
```bash
# Deploy to development
./scripts/deployment/deploy-dev.sh

# Deploy to staging
./scripts/deployment/deploy-staging.sh

# Deploy to production
./scripts/deployment/deploy-prod.sh
```

### Infrastructure
```bash
# Apply infrastructure changes
./scripts/deployment/apply-infrastructure.sh

# Update SSL certificates
./scripts/deployment/update-ssl.sh
```

## 🔧 Maintenance Scripts

### Cleanup
```bash
# Clean up old containers and images
./scripts/maintenance/cleanup-docker.sh

# Clean up log files
./scripts/maintenance/cleanup-logs.sh

# Clean up temporary files
./scripts/maintenance/cleanup-temp.sh
```

### Backup
```bash
# Backup database
./scripts/maintenance/backup-db.sh

# Backup user uploads
./scripts/maintenance/backup-uploads.sh

# Backup configuration
./scripts/maintenance/backup-config.sh
```

## 📊 Monitoring Scripts

### Health Checks
```bash
# Check all services health
./scripts/monitoring/health-check.sh

# Check database connectivity
./scripts/monitoring/check-db.sh

# Check external API endpoints
./scripts/monitoring/check-external-apis.sh
```

### Performance
```bash
# Run performance tests
./scripts/monitoring/performance-test.sh

# Generate performance report
./scripts/monitoring/performance-report.sh
```

## 📝 Usage Guidelines

### Script Requirements
- All scripts must be executable (`chmod +x`)
- Include proper error handling
- Log output for debugging
- Support dry-run mode where applicable

### Environment Variables
Scripts should use environment variables defined in `.env`:

```bash
# Load environment variables
source .env

# Use variables in scripts
echo "Deploying to $APP_ENV"
```

### Logging
All scripts should follow logging conventions:

```bash
# Info message
echo "ℹ️  Starting deployment..."

# Success message
echo "✅ Deployment completed successfully"

# Warning message
echo "⚠️  No changes detected"

# Error message
echo "❌ Deployment failed"
```

## 🔧 Creating New Scripts

When adding new scripts:

1. Choose appropriate directory
2. Follow naming conventions (`kebab-case.sh`)
3. Add usage documentation
4. Include error handling
5. Make script executable
6. Update this README

### Template

```bash
#!/bin/bash

# Description: Brief description of what the script does
# Usage: ./scripts/directory/script-name.sh [options]
# Author: Your Name

set -euo pipefail  # Exit on error, undefined variable, or pipe failure

# Load environment variables
source .env

# Function to display usage
usage() {
    echo "Usage: $0 [options]"
    echo "Options:"
    echo "  -h, --help     Show this help message"
    echo "  -v, --verbose  Enable verbose output"
}

# Parse command line arguments
VERBOSE=false

while [[ $# -gt 0 ]]; do
    case $1 in
        -h|--help)
            usage
            exit 0
            ;;
        -v|--verbose)
            VERBOSE=true
            shift
            ;;
        *)
            echo "Unknown option: $1"
            usage
            exit 1
            ;;
    esac
done

# Main script logic
main() {
    if [ "$VERBOSE" = true ]; then
        echo "ℹ️  Starting script execution..."
    fi
    
    # Add your script logic here
    
    echo "✅ Script completed successfully"
}

# Run main function
main
```

## 🚨 Safety Considerations

- Always test scripts in development first
- Include confirmation prompts for destructive operations
- Implement rollback mechanisms where possible
- Use dry-run modes for infrastructure changes
- Validate inputs before processing

## 📞 Support

For questions about scripts:
- Check script documentation
- Review script logs
- Contact the DevOps team
