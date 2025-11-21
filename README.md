# Rails Predictions Course
## From Zero to Senior Rails Developer in 10 Weeks

Building **predictions.crashbytes.com** as a production Rails application while learning Rails from scratch.

---

## 🎯 Project Goals

1. **Learn Rails** - Go from zero Rails experience to senior-level skills
2. **Build Real App** - Rebuild predictions.crashbytes.com in Rails
3. **Production Ready** - Deploy to production from Week 1
4. **TDD Throughout** - Test-Driven Development from Day 1
5. **Blog Series** - Document journey in 10 Monday blog posts

---

## 📚 10-Week Curriculum

| Week | Module | Focus | Deploy Milestone |
|------|--------|-------|------------------|
| 1 | [Foundations & First Deploy](docs/modules/01-foundations.md) | Setup, Models, Tests, Deploy | Single prediction visible |
| 2 | [Routing, Controllers & Views](docs/modules/02-mvc.md) | RESTful routes, MVC, Hotwire | Full listing + details |
| 3 | [Associations & Data Modeling](docs/modules/03-associations.md) | Multi-model, relationships | Tags, categories working |
| 4 | [Authentication & Authorization](docs/modules/04-auth.md) | Admin login, protected actions | Admin CRUD interface |
| 5 | [Frontend Polish with Hotwire](docs/modules/05-hotwire.md) | Turbo Frames, Stimulus | No-refresh interactions |
| 6 | [Advanced ActiveRecord](docs/modules/06-activerecord.md) | Search, pagination, optimization | Fast, optimized queries |
| 7 | [Background Jobs](docs/modules/07-jobs.md) | Sidekiq, scheduled tasks | Automated tasks |
| 8 | [API Development](docs/modules/08-api.md) | JSON API, versioning | Public API |
| 9 | [Production Concerns](docs/modules/09-production.md) | Logging, monitoring, security | Production-hardened |
| 10 | [Advanced Topics & Launch](docs/modules/10-launch.md) | Caching, CDN, SEO | LIVE on subdomain |

---

## 🛠️ Technology Stack

### Backend
- **Ruby**: 3.3.5 (via rbenv)
- **Rails**: 7.2.2
- **Database**: PostgreSQL 15+ (no SQLite)
- **Testing**: RSpec + FactoryBot + Capybara

### Frontend
- **Framework**: Hotwire (Turbo + Stimulus)
- **CSS**: Tailwind CSS
- **Templates**: ERB

### Infrastructure
- **Deployment**: Fly.io (free tier)
- **CI/CD**: GitHub Actions
- **Monitoring**: Sentry
- **Background Jobs**: Sidekiq + Redis

---

## 🚀 Quick Start

### Prerequisites

- macOS with Homebrew
- Command line basics
- Git fundamentals
- Basic HTML/CSS knowledge

### Initial Setup

See [Setup Guide](docs/setup/ENVIRONMENT-SETUP.md) for detailed instructions.

**Quick version:**

```bash
# Install Ruby via rbenv
brew install rbenv ruby-build
rbenv install 3.3.5
rbenv global 3.3.5

# Install PostgreSQL
brew install postgresql@15
brew services start postgresql@15

# Install Rails
gem install rails -v 7.2.2

# Install Node.js (for asset pipeline)
brew install node

# Install Fly.io CLI
brew install flyctl
flyctl auth login

# Initialize Rails app
rails new predictions --database=postgresql --css=tailwind
cd predictions

# Set up RSpec
# (See Module 1 for details)
```

---

## 📖 Documentation Structure

```
docs/
├── setup/
│   ├── ENVIRONMENT-SETUP.md    # Complete setup guide
│   ├── TROUBLESHOOTING.md       # Common issues & fixes
│   └── GLOSSARY.md              # Rails terminology
├── modules/
│   ├── 01-foundations.md        # Week 1: Setup & Deploy
│   ├── 02-mvc.md                # Week 2: Routes & Views
│   ├── 03-associations.md       # Week 3: Data Modeling
│   ├── 04-auth.md               # Week 4: Authentication
│   ├── 05-hotwire.md            # Week 5: Frontend Polish
│   ├── 06-activerecord.md       # Week 6: Query Optimization
│   ├── 07-jobs.md               # Week 7: Background Jobs
│   ├── 08-api.md                # Week 8: API Development
│   ├── 09-production.md         # Week 9: Production Hardening
│   └── 10-launch.md             # Week 10: Final Launch
└── resources/
    ├── RAILS-CONVENTIONS.md     # Rails naming & patterns
    ├── TESTING-PATTERNS.md      # RSpec best practices
    ├── AI-PROMPTING.md          # Using Claude effectively
    └── DEPLOYMENT-GUIDE.md      # Fly.io deployment details
```

---

## 🏷️ Git Tags

Each module completion is tagged for easy navigation:

```bash
# Checkout specific module
git checkout module-01-complete
git checkout module-02-complete
# ... etc
```

**Current Progress**: Module 0 (Setup)

---

## 🎓 Learning Philosophy

### Core Principles

1. **TDD is Non-Negotiable** - Write tests first, always
2. **Convention Over Configuration** - Learn Rails conventions, follow them
3. **Deploy Early, Deploy Often** - Production from Week 1
4. **Build One App** - No toy examples, progressive complexity
5. **AI-Assisted** - Use Claude for code review, learning
6. **Production Quality** - Real-world patterns, not shortcuts

### TDD Workflow

Every feature follows: **RED → GREEN → REFACTOR**

```ruby
# 1. RED: Write failing test
it "validates title presence" do
  prediction = Prediction.new(title: nil)
  expect(prediction).not_to be_valid
end

# 2. GREEN: Make it pass
validates :title, presence: true

# 3. REFACTOR: Clean up
# Improve, don't break tests
```

---

## 📅 Weekly Workflow

### Monday
- Publish previous week's blog post
- Read current week's module documentation
- Review learning objectives

### Tuesday-Thursday
- TDD implementation of weekly features
- Deploy changes daily
- Commit frequently

### Friday
- Final deployment of week's work
- Tag release: `git tag module-X-complete`
- Document learnings

### Weekend
- Write next week's blog post
- Complete weekly challenge
- Review and reflect

---

## 🔗 Resources

### Official Rails Resources
- [Rails Guides](https://guides.rubyonrails.org) - Start here
- [Rails API Docs](https://api.rubyonrails.org)
- [Rails Doctrine](https://rubyonrails.org/doctrine)

### Testing
- [RSpec Rails Documentation](https://rspec.info/documentation/4.0/rspec-rails/)
- [Better Specs](https://www.betterspecs.org/)

### Community
- [Rails Forum](https://discuss.rubyonrails.org)
- [Stack Overflow](https://stackoverflow.com/questions/tagged/ruby-on-rails)
- [r/rails](https://reddit.com/r/rails)

### Books (Optional)
- *Agile Web Development with Rails 7*
- *The Rails 7 Way*
- *Rails Testing Handbook*

---

## 📊 Success Metrics

### By End of Week 1
- ✅ Rails development environment working
- ✅ First model with full test coverage
- ✅ Deployed to production
- ✅ Comfortable with Rails console

### By End of Week 10
- ✅ predictions.crashbytes.com fully operational
- ✅ All 8 predictions migrated from MDX
- ✅ Admin can create/edit/delete predictions
- ✅ Public can view and vote
- ✅ JSON API functional
- ✅ Production monitoring in place
- ✅ 10 published blog posts
- ✅ Ready for senior Rails interviews

---

## 🤝 Getting Help

### When Stuck
1. Read the error message carefully
2. Check Rails Guides
3. Google the exact error
4. Ask Claude (provide context + error + code)
5. Post on Rails Forum with details

### Red Flags
- Same error for >30 minutes
- Not understanding solutions you find
- Copying code without reading
- Skipping tests to "make it work"
- Not committing for >2 hours

**When you hit a red flag**: Stop, ask for help, don't waste time.

---

## 📝 Current Status

**Phase**: Initial Setup  
**Module**: 0 (Pre-Module 1)  
**Production URL**: (Not yet deployed)  
**GitHub**: https://github.com/CrashBytes/rails-predictions-course  

### Next Steps
1. [ ] Complete environment setup
2. [ ] Initialize Rails app
3. [ ] Set up RSpec
4. [ ] Create Prediction model
5. [ ] Deploy to Fly.io
6. [ ] Tag `module-01-complete`

---

## 💡 What Makes This Different

✅ **Real Production App** - Not a toy, actual predictions.crashbytes.com  
✅ **TDD from Day 1** - Non-negotiable discipline builder  
✅ **Deploy Week 1** - Production experience immediately  
✅ **Modern Rails** - Hotwire, not outdated jQuery  
✅ **PostgreSQL from Start** - No SQLite surprises  
✅ **AI-Assisted** - Document Claude workflow openly  
✅ **Senior Pace** - Intensive, bootcamp-style learning  
✅ **Single Codebase** - Progressive complexity, not toy examples  
✅ **Blog Integration** - Learning journey becomes CrashBytes content  
✅ **Career Focused** - Portfolio piece + interview preparation  

---

## 🚀 Ready to Start?

```bash
# 1. Read the setup guide
open docs/setup/ENVIRONMENT-SETUP.md

# 2. Follow Module 1
open docs/modules/01-foundations.md

# 3. Generate your Rails app
rails new predictions --database=postgresql --css=tailwind

# 4. Start building!
```

**Let's turn you into a senior Rails developer in 10 weeks.** 🚀

---

*Last Updated*: November 21, 2025  
*Current Module*: 0 (Pre-Module 1)  
*Blog Posts Published*: 0/10  
*Production Deployments*: 0
