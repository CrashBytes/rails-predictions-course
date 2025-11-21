#!/bin/bash

# Initialize Git Repository for Rails Predictions Course

echo "🔧 Initializing Git Repository..."
echo ""

# Initialize git if not already done
if [ ! -d ".git" ]; then
    echo "Initializing git repository..."
    git init
    echo "✓ Git repository initialized"
else
    echo "✓ Git repository already initialized"
fi

# Create initial commit
if [ -z "$(git log 2>/dev/null)" ]; then
    echo ""
    echo "Creating initial commit..."
    git add .
    git commit -m "Initial commit: Rails Predictions Course setup

- Add README with curriculum overview
- Add environment setup guide
- Add quick reference documentation
- Add getting started script
- Configure .gitignore

Ready to create Rails app and begin Module 1."
    echo "✓ Initial commit created"
else
    echo "✓ Git already has commits"
fi

echo ""
echo "=============================================="
echo "Next Steps:"
echo "=============================================="
echo ""
echo "1. Create GitHub repository:"
echo "   - Go to: https://github.com/CrashBytes"
echo "   - Create new repo: rails-predictions-course"
echo "   - Make it public"
echo ""
echo "2. Add remote and push:"
echo "   git remote add origin git@github.com:CrashBytes/rails-predictions-course.git"
echo "   git branch -M main"
echo "   git push -u origin main"
echo ""
echo "3. Start Module 1:"
echo "   rails new predictions --database=postgresql --css=tailwind"
echo ""
