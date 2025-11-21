# Module 1: Rails Foundations & First Deploy
## From Zero to Production in Week 1

**Module**: 1 of 10  
**Duration**: 1 week (20-25 hours)  
**Git Tag**: `module-01-complete`  
**Deploy Target**: Single prediction visible at production URL

---

## 🎯 Learning Objectives

By the end of this module, you will:

1. ✅ Install and configure complete Rails development environment
2. ✅ Understand Rails MVC architecture and conventions
3. ✅ Create your first ActiveRecord model with validations
4. ✅ Write your first RSpec tests (TDD workflow)
5. ✅ Deploy a Rails application to production (Fly.io)
6. ✅ Use Rails console for debugging and data exploration

---

## 📋 Prerequisites

- Senior engineering experience (any language)
- Basic command line skills
- Git fundamentals
- macOS with Homebrew installed
- Completed environment setup (see `docs/setup/ENVIRONMENT-SETUP.md`)

---

## 📅 Week 1 Schedule

### Monday: Setup & Understanding (4 hours)
- Read Rails philosophy and conventions
- Complete environment setup
- Initialize Rails app
- First commit

### Tuesday: Model Creation (4 hours)
- Set up RSpec testing framework
- Generate Prediction model
- Write model tests (TDD)
- First migrations

### Wednesday: Implementation (4 hours)
- Implement validations (make tests pass)
- Add scopes and methods
- Rails console exploration
- All tests green

### Thursday: Seed Data (3 hours)
- Create seed data
- Migrate existing prediction from MDX
- Test in Rails console
- Commit progress

### Friday: Deploy! (4 hours)
- Set up Fly.io
- Deploy to production
- Run migrations on production
- Seed production database
- Tag release: `module-01-complete`

### Weekend: Reflect & Write (6 hours)
- Complete Module 1 challenge (Category model)
- Write Module 1 blog post (5,000 words)
- Review and prepare for Module 2

---

## Part 1: Understanding Rails Philosophy

### Why Rails?

Rails is different from most frameworks. Before writing code, understand the **Rails Doctrine**:

1. **Optimize for programmer happiness**
2. **Convention over Configuration** 
3. **The menu is omakase** (Rails chooses good defaults)
4. **No one paradigm** (Use best tool for each job)
5. **Exalt beautiful code**
6. **Provide sharp knives** (Powerful tools, trust developers)
7. **Value integrated systems** (Full-stack framework)
8. **Progress over stability**
9. **Push up a big tent** (Welcome all skill levels)

**For Senior Developers**: These aren't platitudes. They explain why Rails code looks the way it does. Fight these conventions at first, embrace them as you understand the reasoning.

### Rails Conventions

#### Naming Conventions

```
Model: Prediction (singular, capitalized)
  ↓
Table: predictions (plural, lowercase)
  ↓
Controller: PredictionsController (plural)
  ↓
Views: app/views/predictions/ (plural folder)
  ↓
Routes: /predictions (plural URL)
```

**This will feel weird.** Trust the pattern.

### MVC in Rails

```
Request → Router → Controller → Model → Database
                      ↓
                    View → Response
```

- **Model**: Business logic, database interaction
- **View**: HTML templates (ERB)
- **Controller**: Handles requests, coordinates model/view

### Rails Magic vs. Convention

There's no "magic" in Rails—just strong conventions:

```ruby
class Prediction < ApplicationRecord
  # Rails knows:
  # - Table name: predictions
  # - Primary key: id
  # - Timestamps: created_at, updated_at
  # - All configured automatically
end
```

Override when needed:
```ruby
class Prediction < ApplicationRecord
  self.table_name = "forecasts"  # Custom table name
  self.primary_key = "uuid"      # Custom primary key
end
```

But usually, **follow conventions**.

---

## Part 2: Creating Your Rails App

### Step 1: Initialize Rails App

```bash
# Navigate to course directory
cd ~/github/rails-predictions-course

# Create Rails app
rails new predictions --database=postgresql --css=tailwind

# This command:
# - Creates predictions/ directory
# - Generates Rails app structure (~50 files)
# - Installs dependencies (gems)
# - Sets up Tailwind CSS
# - Configures PostgreSQL
# - Initializes Git repository

cd predictions
```

### Step 2: Explore the Structure

```
predictions/
├── app/
│   ├── controllers/    # HTTP request handlers
│   ├── models/         # Business logic & database
│   ├── views/          # HTML templates
│   ├── helpers/        # View helper methods
│   ├── javascript/     # JavaScript files
│   └── assets/         # CSS, images
│
├── config/
│   ├── routes.rb       # URL routing
│   ├── database.yml    # Database config
│   └── environments/   # Environment-specific config
│
├── db/
│   ├── migrate/        # Database migrations
│   ├── schema.rb       # Current DB structure
│   └── seeds.rb        # Seed data
│
├── spec/              # Tests (we'll add this)
├── Gemfile            # Ruby dependencies
└── config.ru          # Rack configuration
```

### Step 3: Create Databases

```bash
# Create development and test databases
rails db:create

# Output:
# Created database 'predictions_development'
# Created database 'predictions_test'
```

### Step 4: Start Server

```bash
rails server
# OR shorthand:
rails s

# Visit: http://localhost:3000
```

You should see Rails welcome page! 🎉

---

## Part 3: Setting Up TDD with RSpec

### Why RSpec?

Rails ships with Minitest. We're using **RSpec** because:
- More popular in Rails community
- Better syntax for BDD (Behavior-Driven Development)
- More expressive test descriptions
- Industry standard

### Install RSpec

**Step 1**: Add to `Gemfile`:

```ruby
group :development, :test do
  gem 'rspec-rails', '~> 6.1'
  gem 'factory_bot_rails', '~> 6.4'
  gem 'faker', '~> 3.2'
end
```

**Step 2**: Install gems:
```bash
bundle install
```

**Step 3**: Generate RSpec configuration:
```bash
rails generate rspec:install
```

This creates:
- `.rspec` - RSpec configuration
- `spec/spec_helper.rb` - RSpec setup
- `spec/rails_helper.rb` - Rails-specific RSpec setup

**Step 4**: Test it works:
```bash
bundle exec rspec

# Output: 0 examples, 0 failures
```

### Configure RSpec (Optional but Recommended)

Edit `.rspec`:
```
--require spec_helper
--format documentation
--color
```

This gives you better formatted test output.

---

## Part 4: Your First Model (TDD Approach)

### The TDD Cycle: RED → GREEN → REFACTOR

```
1. RED:   Write failing test
2. GREEN: Make it pass (simplest way)
3. REFACTOR: Improve code (tests still pass)
4. REPEAT
```

### Step 1: Generate Prediction Model

```bash
rails generate model Prediction \
  title:string \
  statement:text \
  category:string \
  tier:integer \
  confidence:integer \
  target_date:date \
  published_date:date \
  status:string \
  reasoning:text
```

This creates:
- `app/models/prediction.rb` (model class)
- `db/migrate/YYYYMMDDHHMMSS_create_predictions.rb` (migration)
- `spec/models/prediction_spec.rb` (test file)

### Step 2: Examine the Migration

Open `db/migrate/*_create_predictions.rb`:

```ruby
class CreatePredictions < ActiveRecord::Migration[7.2]
  def change
    create_table :predictions do |t|
      t.string :title
      t.text :statement
      t.string :category
      t.integer :tier
      t.integer :confidence
      t.date :target_date
      t.date :published_date
      t.string :status
      t.text :reasoning

      t.timestamps  # Adds created_at and updated_at
    end
  end
end
```

**Migrations are version control for your database.**

### Step 3: Run the Migration

```bash
rails db:migrate

# Output:
# == CreatePredictions: migrating ==================
# -- create_table(:predictions)
#    -> 0.0023s
# == CreatePredictions: migrated (0.0024s) =========
```

Check `db/schema.rb` - Rails maintains this automatically.

### Step 4: Write Tests FIRST (RED Phase)

Edit `spec/models/prediction_spec.rb`:

```ruby
require 'rails_helper'

RSpec.describe Prediction, type: :model do
  describe 'validations' do
    it 'is valid with valid attributes' do
      prediction = Prediction.new(
        title: 'Bitcoin reaches $100k',
        statement: 'Bitcoin will hit $100,000 by end of 2025',
        category: 'Finance',
        tier: 3,
        confidence: 58,
        target_date: Date.new(2025, 12, 31),
        published_date: Date.today,
        status: 'active',
        reasoning: 'Based on halving cycle analysis'
      )
      
      expect(prediction).to be_valid
    end

    it 'is invalid without a title' do
      prediction = Prediction.new(title: nil)
      expect(prediction).not_to be_valid
      expect(prediction.errors[:title]).to include("can't be blank")
    end

    it 'is invalid without a statement' do
      prediction = Prediction.new(statement: nil)
      expect(prediction).not_to be_valid
    end

    it 'is invalid with tier outside 1-3 range' do
      prediction = Prediction.new(
        title: 'Test',
        statement: 'Test',
        tier: 4
      )
      expect(prediction).not_to be_valid
    end

    it 'is invalid with confidence outside 0-100 range' do
      prediction = Prediction.new(
        title: 'Test',
        statement: 'Test',
        confidence: 101
      )
      expect(prediction).not_to be_valid
    end

    it 'is invalid with invalid status' do
      prediction = Prediction.new(
        title: 'Test',
        statement: 'Test',
        status: 'invalid_status'
      )
      expect(prediction).not_to be_valid
    end
  end

  describe 'scopes' do
    before do
      @active = Prediction.create!(
        title: 'Active Prediction',
        statement: 'Something will happen',
        category: 'Technology',
        tier: 1,
        confidence: 70,
        target_date: 1.year.from_now,
        published_date: Date.today,
        status: 'active',
        reasoning: 'Because reasons'
      )

      @evaluated = Prediction.create!(
        title: 'Evaluated Prediction',
        statement: 'Something happened',
        category: 'Technology',
        tier: 1,
        confidence: 70,
        target_date: 1.year.ago,
        published_date: 1.year.ago,
        status: 'evaluated',
        reasoning: 'It was correct'
      )
    end

    it 'returns only active predictions' do
      expect(Prediction.active).to include(@active)
      expect(Prediction.active).not_to include(@evaluated)
    end

    it 'returns only evaluated predictions' do
      expect(Prediction.evaluated).to include(@evaluated)
      expect(Prediction.evaluated).not_to include(@active)
    end
  end
end
```

### Step 5: Run Tests (Should FAIL - RED)

```bash
bundle exec rspec spec/models/prediction_spec.rb

# Output: Multiple failures (expected!)
# This is TDD - tests define what "done" looks like
```

### Step 6: Implement Validations (GREEN Phase)

Edit `app/models/prediction.rb`:

```ruby
class Prediction < ApplicationRecord
  # Validations
  validates :title, presence: true
  validates :statement, presence: true
  validates :tier, 
            presence: true,
            numericality: { only_integer: true },
            inclusion: { in: 1..3 }
  validates :confidence,
            numericality: {
              only_integer: true,
              greater_than_or_equal_to: 0,
              less_than_or_equal_to: 100
            },
            allow_nil: true
  validates :status,
            presence: true,
            inclusion: { in: %w[active evaluated] }

  # Scopes
  scope :active, -> { where(status: 'active') }
  scope :evaluated, -> { where(status: 'evaluated') }
  scope :by_tier, ->(tier) { where(tier: tier) }
  scope :recent, -> { order(created_at: :desc) }
end
```

### Step 7: Run Tests Again (Should PASS - GREEN)

```bash
bundle exec rspec spec/models/prediction_spec.rb

# Output: 8 examples, 0 failures ✅
```

**Congratulations!** You just practiced TDD.

### Step 8: REFACTOR Phase

Look at your code. Can it be improved?

```ruby
# Maybe extract a constant:
class Prediction < ApplicationRecord
  VALID_STATUSES = %w[active evaluated].freeze
  VALID_TIERS = (1..3).freeze
  
  validates :status, inclusion: { in: VALID_STATUSES }
  validates :tier, inclusion: { in: VALID_TIERS }
  
  # ... rest of validations
end
```

Run tests again - should still pass!

---

## Part 5: Rails Console Deep Dive

### Launch Console

```bash
rails console
# OR: rails c
```

You're now in an interactive Ruby environment with your Rails app loaded.

### Create Your First Prediction

```ruby
# Create a prediction
prediction = Prediction.create!(
  title: "Bitcoin hits $100k by 2025",
  statement: "Bitcoin will reach $100,000 before December 31, 2025",
  category: "Finance & Markets",
  tier: 3,
  confidence: 58,
  target_date: Date.new(2025, 12, 31),
  published_date: Date.today,
  status: "active",
  reasoning: "Based on halving cycle and institutional adoption"
)

# Check it saved
prediction.id  # => 1
prediction.persisted?  # => true
prediction.created_at  # => Current timestamp
```

### Query Predictions

```ruby
# Count all
Prediction.count  # => 1

# Find by ID
Prediction.find(1)

# Find by attribute
Prediction.find_by(title: "Bitcoin hits $100k by 2025")

# Where clause
Prediction.where(status: 'active')

# Using scopes
Prediction.active
Prediction.recent
Prediction.by_tier(3)

# Chaining
Prediction.active.recent.limit(5)
```

### Update Predictions

```ruby
prediction = Prediction.first
prediction.confidence = 60
prediction.save

# Or in one line:
prediction.update(confidence: 65)
```

### Delete Predictions

```ruby
prediction = Prediction.last
prediction.destroy
```

### Useful Console Tricks

```ruby
# Reload console after code changes
reload!

# See last SQL query
Prediction.last
# Check terminal logs for SQL

# Exit console
exit
```

---

## Part 6: Seed Data

### Create Seed File

Edit `db/seeds.rb`:

```ruby
# Clear existing data (development only!)
puts "Clearing existing predictions..."
Prediction.destroy_all

puts "Creating predictions..."

# Bitcoin prediction
Prediction.create!(
  title: "Bitcoin Will Reach $100,000 Before End of 2025",
  statement: "Bitcoin (BTC) will reach or exceed $100,000 USD per coin before December 31, 2025",
  category: "Finance & Markets",
  tier: 3,
  confidence: 58,
  target_date: Date.new(2025, 12, 31),
  published_date: Date.new(2025, 10, 16),
  status: "active",
  reasoning: <<~REASONING
    Based on halving cycle analysis, institutional adoption via ETFs, and macroeconomic conditions.
    
    Bullish factors: Institutional ETF inflows, halving cycle timing, potential Fed rate cuts.
    Bearish factors: Resistance at previous ATH, regulatory risks, macro headwinds.
    
    Historical halving pattern suggests peak 18-20 months post-halving.
    December 2025 is 20 months after April 2024 halving.
  REASONING
)

# OpenAI prediction (evaluated)
Prediction.create!(
  title: "Major Leadership Change at OpenAI Before End of 2023",
  statement: "OpenAI would experience significant leadership change or governance crisis before end of 2023",
  category: "Corporate",
  tier: 1,
  confidence: 45,
  target_date: Date.new(2023, 12, 31),
  published_date: Date.new(2023, 9, 15),
  status: "evaluated",
  reasoning: <<~REASONING
    Predicted based on board structure anomalies and rapid growth tensions.
    
    What happened: Board fired Sam Altman on Nov 17, 2023. 
    Employee revolt led to his reinstatement 5 days later.
    Board was completely restructured.
    
    Prediction validated at 95% accuracy - correctly identified governance crisis,
    timeline, and key players, but didn't anticipate the reversal.
  REASONING
)

puts "Created #{Prediction.count} predictions"
puts "✓ Seeding complete!"
```

### Run Seeds

```bash
rails db:seed

# Output:
# Clearing existing predictions...
# Creating predictions...
# Created 2 predictions
# ✓ Seeding complete!
```

### Verify in Console

```bash
rails c
> Prediction.count
=> 2
> Prediction.pluck(:title)
=> ["Bitcoin Will Reach...", "Major Leadership Change..."]
> Prediction.active.count
=> 1
> Prediction.evaluated.count
=> 1
```

---

## Part 7: First Deployment to Fly.io

### Why Deploy Now?

- Catch deployment issues early
- Feel the thrill of production code
- Verify everything works outside localhost
- Start good habits (deploy often)

### Step 1: Commit Your Code

```bash
git status
git add .
git commit -m "Add Prediction model with validations and seed data

- Implements TDD with RSpec
- Validates title, tier, confidence, status
- Adds active/evaluated scopes
- Seeds 2 predictions (1 active, 1 evaluated)
- All tests passing

Ready for first deployment."
```

### Step 2: Initialize Fly App

```bash
# Launch interactive setup
fly launch

# Prompts:
# App Name: predictions-crashbytes (or let Fly generate)
# Region: Choose closest to you
# PostgreSQL database? Yes
# Configuration: Development (free tier)
# Deploy now? No (we'll configure first)
```

This creates:
- `fly.toml` (Fly configuration)
- `Dockerfile` (containerization)

### Step 3: Set Secrets

```bash
# Set Rails master key
fly secrets set RAILS_MASTER_KEY=$(cat config/master.key)

# Set environment
fly secrets set RAILS_ENV=production
```

### Step 4: Deploy!

```bash
fly deploy

# This:
# - Builds Docker image (~3 minutes)
# - Deploys to Fly.io
# - Runs database migrations automatically
# - Starts your app
```

Wait patiently. First deploy takes 3-5 minutes.

### Step 5: Seed Production Database

```bash
# Open SSH console
fly ssh console

# Inside the console, run:
/app/bin/rails db:seed

# Output:
# Clearing existing predictions...
# Creating predictions...
# Created 2 predictions
# ✓ Seeding complete!

exit
```

### Step 6: Visit Your Production App

```bash
fly open

# OR manually visit:
# https://your-app-name.fly.dev
```

You should see the Rails welcome page. **Your app is live!** 🎉

### Step 7: Verify Database

```bash
# Open Rails console in production
fly ssh console -C "/app/bin/rails console"

# In the console:
> Prediction.count
=> 2
> Prediction.pluck(:title)
=> ["Bitcoin Will Reach...", "Major Leadership Change..."]
> exit
```

Perfect! Your database has data in production.

---

## Part 8: Troubleshooting Deployment

### Check Logs

```bash
fly logs
```

### Common Issues

**1. "Failed to connect to database"**
```bash
# Check DATABASE_URL secret
fly secrets list

# Should show DATABASE_URL automatically set by Fly
```

**2. "Can't find master.key"**
```bash
# Set the master key
fly secrets set RAILS_MASTER_KEY=$(cat config/master.key)
```

**3. "Migration failed"**
```bash
# SSH in and run manually
fly ssh console
/app/bin/rails db:migrate
```

**4. "App crashed"**
```bash
# Check logs for specific error
fly logs

# Common: Missing secret key base
fly secrets set SECRET_KEY_BASE=$(rails secret)
```

---

## Part 9: Tag Your Release

```bash
# Tag this milestone
git tag -a module-01-complete -m "Module 1 Complete: Rails Foundations & First Deploy

- Rails app with PostgreSQL
- Prediction model with validations
- RSpec test suite (100% passing)
- Seed data for development
- Deployed to production (Fly.io)
- 2 predictions visible in production

Next: Module 2 - Routing, Controllers & Views"

# Push tag to GitHub
git push origin module-01-complete
```

---

## Module 1 Challenge (Weekend Project)

### Task: Add Category Model with Association

Build on what you learned by adding a second model.

**Requirements**:

1. **Generate Category Model**
   ```bash
   rails generate model Category name:string description:text
   ```

2. **Add Validations** (TDD!)
   - Name must be present
   - Name must be unique
   - Write tests first, then implement

3. **Add Foreign Key to Predictions**
   ```bash
   rails generate migration AddCategoryToPredictions category:references
   ```

4. **Set Up Association**
   ```ruby
   # app/models/prediction.rb
   belongs_to :category
   
   # app/models/category.rb
   has_many :predictions
   ```

5. **Update Seeds**
   - Create categories: Finance, Technology, Corporate, Social
   - Update predictions to use categories

6. **Test Association**
   - Write RSpec tests for associations
   - Test in Rails console
   - Deploy to production

**Success Criteria**:
- All tests passing
- Association queries work in console
- Deployed to production successfully
- New tag: `module-01-challenge-complete`

**Estimated Time**: 4-6 hours

---

## What You Accomplished This Week

### Technical Skills ✅
- Installed complete Rails development environment
- Created first Rails application
- Implemented TDD with RSpec
- Built ActiveRecord model with validations
- Wrote database migrations
- Created seed data
- Deployed to production
- Used Rails console for debugging

### Rails Concepts Mastered ✅
- MVC architecture
- Rails conventions (naming, structure)
- ActiveRecord (ORM, validations, scopes)
- Migrations (database version control)
- Testing with RSpec
- Git workflow
- Production deployment

### Production Experience ✅
- PostgreSQL from Day 1
- Fly.io deployment
- Environment configuration
- Production database management
- Troubleshooting deployments

---

## Next Week: Module 2 Preview

**Focus**: Routing, Controllers & Views

You'll learn:
- RESTful routing in Rails
- Building controllers with CRUD actions
- Creating ERB views and layouts
- Styling with Tailwind CSS
- Integration testing with Capybara

**By End of Week 2**: Full web interface for viewing predictions. No more Rails console—real web pages!

---

## Resources

### Official Rails Docs
- [Rails Guides](https://guides.rubyonrails.org)
- [Active Record Basics](https://guides.rubyonrails.org/active_record_basics.html)
- [Active Record Validations](https://guides.rubyonrails.org/active_record_validations.html)
- [Testing Rails Applications](https://guides.rubyonrails.org/testing.html)

### Testing
- [RSpec Rails Documentation](https://rspec.info/documentation/4.0/rspec-rails/)
- [Better Specs](https://www.betterspecs.org/)

### Deployment
- [Fly.io Rails Guide](https://fly.io/docs/rails/getting-started/)

---

## Conclusion

You went from zero Rails to production in one week. This isn't a toy app—it's the foundation of predictions.crashbytes.com.

**What's Different**:
- Production database from Day 1
- TDD from the start
- Deployed in Week 1
- Real project, not tutorial

**Mindset Shift**: You're not learning Rails in isolation. You're building a production application while learning Rails.

Keep this momentum going. Next Monday, Module 2 goes live. 🚀

---

*Git Tag*: `module-01-complete`  
*Production URL*: https://your-app.fly.dev  
*Test Coverage*: 100% (model tests)  
*Next Module*: Routing, Controllers & Views
