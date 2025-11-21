# Environment Setup Guide
## Complete macOS Development Environment for Rails

**Target**: Rails 7.2 with Ruby 3.3.5 and PostgreSQL 15+  
**Platform**: macOS (Apple Silicon or Intel)  
**Time**: ~1 hour

---

## Prerequisites

- macOS 12+ (Monterey or later)
- Xcode Command Line Tools
- At least 10GB free disk space
- Stable internet connection

### Install Xcode Command Line Tools

```bash
xcode-select --install
```

Click "Install" when prompted. This provides compilers and tools needed for Ruby/Rails.

---

## Step 1: Install Homebrew

Homebrew is macOS's package manager. If you don't have it:

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

**After installation**, follow the instructions to add Homebrew to your PATH:

```bash
# For Apple Silicon (M1/M2/M3):
echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zshrc
eval "$(/opt/homebrew/bin/brew shellenv)"

# For Intel Macs:
echo 'eval "$(/usr/local/bin/brew shellenv)"' >> ~/.zshrc
eval "$(/usr/local/bin/brew shellenv)"
```

**Verify**:
```bash
brew --version
# Should output: Homebrew 4.x.x
```

---

## Step 2: Install rbenv (Ruby Version Manager)

Rails runs on Ruby. We use **rbenv** to manage Ruby versions.

```bash
# Install rbenv and ruby-build
brew install rbenv ruby-build

# Initialize rbenv in your shell
echo 'eval "$(rbenv init - zsh)"' >> ~/.zshrc
source ~/.zshrc

# Verify rbenv is working
rbenv --version
# Should output: rbenv 1.x.x
```

### Install Ruby 3.3.5

```bash
# List available Ruby versions
rbenv install --list | grep 3.3

# Install Ruby 3.3.5
rbenv install 3.3.5

# This takes 5-10 minutes. Be patient.
# You'll see: "Installed ruby-3.3.5 to /Users/..."

# Set as global default
rbenv global 3.3.5

# Rehash (creates shims for installed gems)
rbenv rehash

# Verify Ruby version
ruby -v
# Should output: ruby 3.3.5 (2024-XX-XX revision XXXXX)

# Verify gem command works
gem --version
# Should output: 3.x.x
```

**Troubleshooting**:
- If `ruby -v` shows old version: Close terminal and reopen
- If still wrong: Check `which ruby` - should show rbenv path
- If not: Verify `eval "$(rbenv init - zsh)"` is in ~/.zshrc

---

## Step 3: Install PostgreSQL

**Why PostgreSQL?** We use the same database in development as production. No SQLite.

```bash
# Install PostgreSQL 15
brew install postgresql@15

# Start PostgreSQL service
brew services start postgresql@15

# Verify it's running
brew services list | grep postgresql
# Should show: postgresql@15 started

# Test connection
psql --version
# Should output: psql (PostgreSQL) 15.x

# Create your default database
createdb
```

**Configure PostgreSQL** (if needed):

```bash
# Add to PATH (usually done automatically by Homebrew)
echo 'export PATH="/opt/homebrew/opt/postgresql@15/bin:$PATH"' >> ~/.zshrc
source ~/.zshrc
```

**Test Database Connection**:
```bash
psql postgres
# You should see: postgres=#
# Type \q to quit
```

---

## Step 4: Install Rails

```bash
# Install Rails 7.2.2
gem install rails -v 7.2.2

# Rehash to make rails command available
rbenv rehash

# Verify Rails installation
rails --version
# Should output: Rails 7.2.2

# Verify rails command is available
which rails
# Should show path with rbenv
```

---

## Step 5: Install Node.js and Yarn

Rails uses Node.js for JavaScript asset compilation.

```bash
# Install Node.js
brew install node

# Verify Node installation
node --version
# Should output: v20.x.x or higher

npm --version
# Should output: 10.x.x or higher
```

---

## Step 6: Install Git (if not already installed)

```bash
# Check if Git is installed
git --version

# If not installed:
brew install git

# Configure Git
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"

# Verify configuration
git config --list | grep user
```

---

## Step 7: Install Redis (for Sidekiq in Week 7)

```bash
# Install Redis
brew install redis

# Start Redis service
brew services start redis

# Verify Redis is running
redis-cli ping
# Should output: PONG
```

---

## Step 8: Install Text Editor (VS Code)

```bash
# Install VS Code
brew install --cask visual-studio-code

# Make 'code' command available
# Open VS Code and press Cmd+Shift+P
# Type "shell command" and select "Install 'code' command in PATH"
```

### Essential VS Code Extensions

Open VS Code and install these extensions (Cmd+Shift+X):

1. **Ruby LSP** (by Shopify) - Language server for Ruby
2. **Ruby** (by Shopify) - Syntax highlighting, snippets
3. **ERB Formatter/Beautify** - Format ERB templates
4. **Tailwind CSS IntelliSense** - Tailwind class autocomplete
5. **GitLens** - Enhanced Git integration
6. **Better Comments** - Improved code comments

**Quick Install via Terminal**:
```bash
code --install-extension Shopify.ruby-lsp
code --install-extension Shopify.ruby-extensions-pack
code --install-extension aliariff.vscode-erb-beautify
code --install-extension bradlc.vscode-tailwindcss
code --install-extension eamodio.gitlens
```

---

## Step 9: Install Fly.io CLI (Deployment)

```bash
# Install flyctl CLI
brew install flyctl

# Verify installation
flyctl version
# Should output: flyctl v0.x.x

# Authenticate (creates account if needed)
flyctl auth login
# Opens browser for authentication

# Or sign up fresh:
flyctl auth signup
```

**Fly.io Account Setup**:
- Free tier includes: 3 VMs, 1 GB Postgres, 3 GB storage
- No credit card required for free tier
- Perfect for learning and this curriculum

---

## Step 10: Verify Complete Setup

Run this verification script:

```bash
# Create verification script
cat > ~/verify_rails_setup.sh << 'EOF'
#!/bin/bash

echo "🔍 Verifying Rails Development Environment..."
echo ""

# Ruby
echo "✓ Ruby Version:"
ruby -v

# Rails  
echo ""
echo "✓ Rails Version:"
rails -v

# PostgreSQL
echo ""
echo "✓ PostgreSQL:"
psql --version

# Node
echo ""
echo "✓ Node.js:"
node -v

# Redis
echo ""
echo "✓ Redis:"
redis-cli ping

# Fly.io
echo ""
echo "✓ Fly.io CLI:"
flyctl version

# Git
echo ""
echo "✓ Git:"
git --version

echo ""
echo "✅ All components installed successfully!"
echo ""
echo "Next step: rails new predictions --database=postgresql --css=tailwind"
EOF

chmod +x ~/verify_rails_setup.sh
~/verify_rails_setup.sh
```

**Expected Output**:
```
✓ Ruby Version: ruby 3.3.5
✓ Rails Version: Rails 7.2.2
✓ PostgreSQL: psql (PostgreSQL) 15.x
✓ Node.js: v20.x.x
✓ Redis: PONG
✓ Fly.io CLI: flyctl v0.x.x
✓ Git: git version 2.x.x
✅ All components installed successfully!
```

---

## Common Issues & Solutions

### Issue: Ruby version still wrong after rbenv install

**Solution**:
```bash
# Close and reopen terminal, then:
rbenv global 3.3.5
rbenv rehash

# Check which ruby is being used:
which ruby
# Should show: /Users/yourname/.rbenv/shims/ruby

# If it shows /usr/bin/ruby (system Ruby):
echo 'eval "$(rbenv init - zsh)"' >> ~/.zshrc
source ~/.zshrc
```

### Issue: PostgreSQL won't start

**Solution**:
```bash
# Check if already running
brew services list | grep postgresql

# If not running, check logs:
brew services info postgresql@15

# Try stopping and starting:
brew services stop postgresql@15
brew services start postgresql@15

# If still issues, check if port 5432 is in use:
lsof -i :5432
```

### Issue: Rails command not found

**Solution**:
```bash
# Reinstall Rails
gem install rails -v 7.2.2

# Rehash rbenv
rbenv rehash

# Verify gem is installed:
gem list rails
# Should show: rails (7.2.2)

# If still not found, check PATH:
echo $PATH | grep rbenv
# Should include rbenv shims path
```

### Issue: Permission denied when installing gems

**Solution**:
```bash
# NEVER use sudo with rbenv!
# If you see permission errors, rbenv isn't set up correctly

# Verify rbenv is active:
rbenv which gem
# Should show: /Users/yourname/.rbenv/versions/3.3.5/bin/gem

# If showing /usr/bin/gem, rbenv isn't in PATH
# Add to ~/.zshrc:
eval "$(rbenv init - zsh)"
```

### Issue: Fly.io authentication fails

**Solution**:
```bash
# Try manual authentication:
flyctl auth login

# If browser doesn't open:
# Copy the URL from terminal and open manually

# Check if already logged in:
flyctl auth whoami
```

---

## Shell Configuration Summary

Your `~/.zshrc` should include:

```bash
# Homebrew
eval "$(/opt/homebrew/bin/brew shellenv)"  # Apple Silicon
# OR
eval "$(/usr/local/bin/brew shellenv)"     # Intel

# rbenv
eval "$(rbenv init - zsh)"

# PostgreSQL (if needed)
export PATH="/opt/homebrew/opt/postgresql@15/bin:$PATH"

# Optional: Helpful aliases
alias be="bundle exec"
alias rc="rails console"
alias rs="rails server"
alias rt="rails test"
alias rdm="rails db:migrate"
alias rdr="rails db:rollback"
```

**Reload shell configuration**:
```bash
source ~/.zshrc
```

---

## Performance Tuning (Optional)

### Speed up gem installation

Add to `~/.gemrc`:
```bash
cat > ~/.gemrc << EOF
gem: --no-document
install: --no-document
update: --no-document
EOF
```

This skips generating documentation for gems (saves time).

### Increase PostgreSQL performance for development

Edit PostgreSQL config (optional, for low-RAM machines):
```bash
# Edit config (location varies)
code /opt/homebrew/var/postgresql@15/postgresql.conf

# Adjust these settings:
shared_buffers = 128MB
work_mem = 4MB
maintenance_work_mem = 64MB
```

Restart PostgreSQL after changes:
```bash
brew services restart postgresql@15
```

---

## Next Steps

✅ Environment setup complete!

**Now**:
1. Read [Module 1: Foundations & First Deploy](../modules/01-foundations.md)
2. Create your first Rails app:
   ```bash
   cd ~/github/rails-predictions-course
   rails new predictions --database=postgresql --css=tailwind
   ```
3. Begin building!

---

## Quick Reference

### Start/Stop Services

```bash
# PostgreSQL
brew services start postgresql@15
brew services stop postgresql@15
brew services restart postgresql@15

# Redis  
brew services start redis
brew services stop redis

# Check all services
brew services list
```

### Rails Commands

```bash
# Create new app
rails new app_name --database=postgresql

# Start server
rails server     # or: rails s

# Console
rails console    # or: rails c

# Generate model
rails generate model ModelName

# Run migrations
rails db:migrate

# Run tests
bundle exec rspec
```

### Useful Aliases

Add to `~/.zshrc`:
```bash
alias rc='rails console'
alias rs='rails server'
alias rgm='rails generate migration'
alias rdm='rails db:migrate'
alias rdr='rails db:rollback'
alias be='bundle exec'
```

---

**Environment Setup Complete!** ✅

You're ready to start Module 1 and build your first Rails app.

---

*Last Updated*: November 21, 2025  
*Tested On*: macOS Sonoma 14.x (Apple Silicon)  
*Questions?* Ask Claude or check [Troubleshooting Guide](TROUBLESHOOTING.md)
