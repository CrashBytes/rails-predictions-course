#!/bin/bash

# Rails Predictions Course - Getting Started Script
# This script helps you verify your environment and get started

set -e  # Exit on any error

echo "🚀 Rails Predictions Course - Getting Started"
echo "=============================================="
echo ""

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Check if command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Print success message
success() {
    echo -e "${GREEN}✓${NC} $1"
}

# Print warning message
warning() {
    echo -e "${YELLOW}⚠${NC} $1"
}

# Print error message
error() {
    echo -e "${RED}✗${NC} $1"
}

echo "Step 1: Checking Prerequisites..."
echo "-----------------------------------"

# Check Ruby
if command_exists ruby; then
    RUBY_VERSION=$(ruby -v | cut -d' ' -f2)
    success "Ruby installed: $RUBY_VERSION"
    if [[ "$RUBY_VERSION" == 3.3.* ]]; then
        success "Ruby version is correct (3.3.x)"
    else
        warning "Expected Ruby 3.3.x, found $RUBY_VERSION"
        echo "  Run: rbenv install 3.3.5 && rbenv global 3.3.5"
    fi
else
    error "Ruby not found"
    echo "  Run: brew install rbenv ruby-build"
    echo "  Then: rbenv install 3.3.5"
    exit 1
fi

# Check Rails
if command_exists rails; then
    RAILS_VERSION=$(rails -v | cut -d' ' -f2)
    success "Rails installed: $RAILS_VERSION"
    if [[ "$RAILS_VERSION" == 7.2.* ]]; then
        success "Rails version is correct (7.2.x)"
    else
        warning "Expected Rails 7.2.x, found $RAILS_VERSION"
        echo "  Run: gem install rails -v 7.2.2"
    fi
else
    error "Rails not found"
    echo "  Run: gem install rails -v 7.2.2"
    exit 1
fi

# Check PostgreSQL
if command_exists psql; then
    POSTGRES_VERSION=$(psql --version | cut -d' ' -f3 | cut -d'.' -f1)
    success "PostgreSQL installed: version $POSTGRES_VERSION"
    if [ "$POSTGRES_VERSION" -ge 15 ]; then
        success "PostgreSQL version is correct (15+)"
    else
        warning "Expected PostgreSQL 15+, found version $POSTGRES_VERSION"
    fi
else
    error "PostgreSQL not found"
    echo "  Run: brew install postgresql@15"
    exit 1
fi

# Check Node
if command_exists node; then
    NODE_VERSION=$(node -v)
    success "Node.js installed: $NODE_VERSION"
else
    error "Node.js not found"
    echo "  Run: brew install node"
    exit 1
fi

# Check Git
if command_exists git; then
    GIT_VERSION=$(git --version | cut -d' ' -f3)
    success "Git installed: $GIT_VERSION"
else
    error "Git not found"
    echo "  Run: brew install git"
    exit 1
fi

# Check Fly.io (optional but recommended)
if command_exists flyctl; then
    FLY_VERSION=$(flyctl version | head -n1 | cut -d' ' -f3)
    success "Fly.io CLI installed: $FLY_VERSION"
else
    warning "Fly.io CLI not found (optional for deployment)"
    echo "  Run: brew install flyctl"
fi

# Check Redis (for later modules)
if command_exists redis-cli; then
    success "Redis installed"
else
    warning "Redis not found (needed for Module 7)"
    echo "  Run: brew install redis"
fi

echo ""
echo "Step 2: Checking Directory Structure..."
echo "----------------------------------------"

# Check if we're in the right directory
if [ -f "README.md" ] && [ -d "docs" ]; then
    success "In correct directory (rails-predictions-course)"
else
    error "Not in rails-predictions-course directory"
    echo "  Run: cd ~/github/rails-predictions-course"
    exit 1
fi

# Check documentation exists
if [ -f "docs/setup/ENVIRONMENT-SETUP.md" ]; then
    success "Documentation files present"
else
    warning "Some documentation files missing"
fi

echo ""
echo "Step 3: Git Status..."
echo "---------------------"

# Check if git is initialized
if [ -d ".git" ]; then
    success "Git repository initialized"
    
    # Check if there are uncommitted changes
    if git diff-index --quiet HEAD --; then
        success "No uncommitted changes"
    else
        warning "You have uncommitted changes"
        echo "  Run: git status to see details"
    fi
    
    # Check if remote is set
    if git remote | grep -q origin; then
        REMOTE_URL=$(git remote get-url origin)
        success "Git remote configured: $REMOTE_URL"
    else
        warning "No git remote configured"
        echo "  Set up GitHub repo and run:"
        echo "  git remote add origin git@github.com:CrashBytes/rails-predictions-course.git"
    fi
else
    warning "Git repository not initialized"
    echo "  Run: git init"
fi

echo ""
echo "Step 4: Next Steps..."
echo "---------------------"

# Check if Rails app exists
if [ -d "predictions" ]; then
    success "Rails app 'predictions' already exists"
    echo ""
    echo "  To work on your app:"
    echo "  cd predictions"
    echo "  rails server"
else
    warning "Rails app 'predictions' not yet created"
    echo ""
    echo "  To create your Rails app, run:"
    echo "  ${GREEN}rails new predictions --database=postgresql --css=tailwind${NC}"
    echo ""
fi

echo ""
echo "=============================================="
echo "📚 Recommended Reading Order:"
echo "=============================================="
echo "1. docs/setup/ENVIRONMENT-SETUP.md (if you haven't already)"
echo "2. docs/modules/01-foundations.md (start Module 1)"
echo ""

echo "=============================================="
echo "🎯 Quick Commands:"
echo "=============================================="
echo "Create Rails app:  rails new predictions --database=postgresql --css=tailwind"
echo "Start server:      cd predictions && rails server"
echo "Open console:      cd predictions && rails console"
echo "Run tests:         cd predictions && bundle exec rspec"
echo ""

echo "=============================================="
echo "✅ Environment Check Complete!"
echo "=============================================="
echo ""
echo "You're ready to start building! 🚀"
echo ""
echo "Questions? Check docs/setup/TROUBLESHOOTING.md"
echo "Or ask Claude for help anytime."
echo ""
