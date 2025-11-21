# Rails Quick Reference
## Essential Commands & Patterns for This Course

---

## Rails CLI Commands

### App Creation
```bash
rails new app_name                       # Create new Rails app
rails new app_name -d postgresql         # With PostgreSQL
rails new app_name -d postgresql --api   # API-only mode
rails new app_name -d postgresql --css=tailwind  # With Tailwind
```

### Server & Console
```bash
rails server                # Start server (localhost:3000)
rails s                     # Shorthand
rails s -p 4000            # Use port 4000

rails console              # Open Rails console
rails c                    # Shorthand
rails c --sandbox          # Rollback on exit
```

### Generators
```bash
rails generate model User          # Generate model
rails g model User                 # Shorthand

rails generate controller Users    # Generate controller
rails g controller Users index show new create edit update destroy

rails generate migration AddEmailToUsers email:string
rails g migration CreateJoinTableUsersProjects users projects

rails generate scaffold Post title:string body:text
# Generates: model, migration, controller, views, tests
```

### Database
```bash
rails db:create            # Create database
rails db:migrate           # Run migrations
rails db:rollback          # Rollback last migration
rails db:rollback STEP=3   # Rollback 3 migrations
rails db:reset             # Drop, create, migrate
rails db:seed              # Run seed file
rails db:setup             # Create, migrate, seed
rails db:drop              # Drop database (⚠️ destroys data)

rails db:migrate:status    # Show migration status
rails db:schema:dump       # Update schema.rb
rails db:version           # Show current migration version
```

### Testing
```bash
rails test                 # Run all tests
rails test test/models     # Run specific test directory

# With RSpec:
bundle exec rspec                    # Run all specs
bundle exec rspec spec/models        # Run model specs
bundle exec rspec spec/models/user_spec.rb  # Run specific file
bundle exec rspec spec/models/user_spec.rb:10  # Run specific line
```

### Routes
```bash
rails routes               # Show all routes
rails routes | grep users  # Filter routes
rails routes -c users      # Routes for UsersController
rails routes -g new        # Routes with 'new' in them
```

### Other Useful Commands
```bash
rails about                # Show Rails version info
rails stats                # Show code statistics
rails notes                # Show TODO/FIXME comments
rails tmp:clear            # Clear tmp directory
rails log:clear            # Clear log files
rails assets:precompile    # Compile assets (production)
```

---

## Model Patterns

### Validations
```ruby
# Presence
validates :title, presence: true

# Length
validates :title, length: { minimum: 3, maximum: 100 }

# Uniqueness
validates :email, uniqueness: true
validates :email, uniqueness: { case_sensitive: false }

# Format
validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }

# Numericality
validates :tier, numericality: { only_integer: true }
validates :confidence, numericality: { 
  greater_than_or_equal_to: 0, 
  less_than_or_equal_to: 100 
}

# Inclusion
validates :status, inclusion: { in: %w[active inactive] }

# Custom
validate :custom_validation_method
def custom_validation_method
  errors.add(:field, "error message") if condition
end
```

### Associations
```ruby
# One-to-Many
class User < ApplicationRecord
  has_many :posts
end

class Post < ApplicationRecord
  belongs_to :user
end

# Many-to-Many (with join table)
class User < ApplicationRecord
  has_many :enrollments
  has_many :courses, through: :enrollments
end

class Course < ApplicationRecord
  has_many :enrollments
  has_many :users, through: :enrollments
end

class Enrollment < ApplicationRecord
  belongs_to :user
  belongs_to :course
end

# One-to-One
class User < ApplicationRecord
  has_one :profile
end

class Profile < ApplicationRecord
  belongs_to :user
end
```

### Scopes
```ruby
class Prediction < ApplicationRecord
  scope :active, -> { where(status: 'active') }
  scope :recent, -> { order(created_at: :desc) }
  scope :by_tier, ->(tier) { where(tier: tier) }
  
  # Chainable
  # Prediction.active.recent.limit(10)
end
```

### Callbacks
```ruby
class User < ApplicationRecord
  before_save :normalize_email
  after_create :send_welcome_email
  before_destroy :check_dependencies
  
  private
  
  def normalize_email
    self.email = email.downcase.strip
  end
end

# Callback order:
# before_validation
# after_validation
# before_save
# before_create (for new records)
# after_create
# after_save
```

---

## Query Patterns

### Basic Queries
```ruby
# Find by ID
User.find(1)              # Raises if not found
User.find_by(id: 1)       # Returns nil if not found

# Find by attribute
User.find_by(email: "user@example.com")

# Where clause
User.where(active: true)
User.where("age > ?", 18)
User.where.not(role: 'admin')

# First, Last, All
User.first
User.last
User.all

# Counting
User.count
User.where(active: true).count

# Existence
User.exists?(email: "user@example.com")
```

### Advanced Queries
```ruby
# Order
User.order(created_at: :desc)
User.order(name: :asc, email: :desc)

# Limit & Offset
User.limit(10)
User.offset(20).limit(10)  # Pagination

# Select specific columns
User.select(:id, :email)

# Pluck (returns array)
User.pluck(:email)         # ["a@x.com", "b@x.com"]
User.pluck(:id, :email)    # [[1, "a@x.com"], [2, "b@x.com"]]

# Joins
User.joins(:posts)
User.joins(:posts).where(posts: { published: true })

# Includes (eager loading, prevents N+1)
User.includes(:posts)
User.includes(posts: :comments)

# Distinct
User.select(:city).distinct
```

### Avoiding N+1 Queries
```ruby
# ❌ Bad (N+1 query)
users = User.all
users.each do |user|
  puts user.posts.count  # Query for each user
end

# ✅ Good (single query)
users = User.includes(:posts)
users.each do |user|
  puts user.posts.count  # Uses preloaded data
end
```

---

## Controller Patterns

### Basic CRUD
```ruby
class PredictionsController < ApplicationController
  before_action :set_prediction, only: [:show, :edit, :update, :destroy]
  
  def index
    @predictions = Prediction.all
  end
  
  def show
  end
  
  def new
    @prediction = Prediction.new
  end
  
  def create
    @prediction = Prediction.new(prediction_params)
    if @prediction.save
      redirect_to @prediction, notice: 'Created successfully'
    else
      render :new, status: :unprocessable_entity
    end
  end
  
  def edit
  end
  
  def update
    if @prediction.update(prediction_params)
      redirect_to @prediction, notice: 'Updated successfully'
    else
      render :edit, status: :unprocessable_entity
    end
  end
  
  def destroy
    @prediction.destroy
    redirect_to predictions_url, notice: 'Deleted successfully'
  end
  
  private
  
  def set_prediction
    @prediction = Prediction.find(params[:id])
  end
  
  def prediction_params
    params.require(:prediction).permit(:title, :statement, :confidence)
  end
end
```

### Strong Parameters
```ruby
# Permit single attributes
params.require(:user).permit(:name, :email)

# Permit arrays
params.require(:user).permit(:name, role_ids: [])

# Permit nested attributes
params.require(:user).permit(:name, address: [:street, :city, :zip])
```

---

## Routing Patterns

### RESTful Resources
```ruby
# config/routes.rb

# Full REST resource
resources :predictions
# Creates: index, show, new, create, edit, update, destroy

# Limited actions
resources :predictions, only: [:index, :show]
resources :predictions, except: [:destroy]

# Nested resources
resources :users do
  resources :posts
end
# Creates paths like: /users/:user_id/posts

# Shallow nesting
resources :users do
  resources :posts, shallow: true
end
# /users/:user_id/posts      (index, new, create)
# /posts/:id                  (show, edit, update, destroy)

# Custom routes
resources :predictions do
  member do
    post :publish    # /predictions/:id/publish
  end
  
  collection do
    get :search      # /predictions/search
  end
end

# Root route
root 'predictions#index'

# Simple routes
get '/about', to: 'pages#about'
post '/contact', to: 'pages#contact'
```

---

## Testing with RSpec

### Model Specs
```ruby
# spec/models/prediction_spec.rb
require 'rails_helper'

RSpec.describe Prediction, type: :model do
  describe 'validations' do
    it 'is valid with valid attributes' do
      prediction = Prediction.new(title: 'Test', confidence: 50)
      expect(prediction).to be_valid
    end
    
    it 'is invalid without a title' do
      prediction = Prediction.new(title: nil)
      expect(prediction).not_to be_valid
      expect(prediction.errors[:title]).to include("can't be blank")
    end
  end
  
  describe 'associations' do
    it { should belong_to(:user) }
    it { should have_many(:votes) }
  end
  
  describe 'scopes' do
    it 'returns active predictions' do
      active = create(:prediction, status: 'active')
      inactive = create(:prediction, status: 'inactive')
      
      expect(Prediction.active).to include(active)
      expect(Prediction.active).not_to include(inactive)
    end
  end
end
```

### Request Specs
```ruby
# spec/requests/predictions_spec.rb
require 'rails_helper'

RSpec.describe "Predictions", type: :request do
  describe "GET /predictions" do
    it "returns success" do
      get predictions_path
      expect(response).to have_http_status(:success)
    end
    
    it "renders all predictions" do
      create_list(:prediction, 3)
      get predictions_path
      expect(response.body).to include("Predictions")
    end
  end
  
  describe "POST /predictions" do
    context "with valid parameters" do
      it "creates a new prediction" do
        expect {
          post predictions_path, params: { 
            prediction: attributes_for(:prediction)
          }
        }.to change(Prediction, :count).by(1)
      end
    end
  end
end
```

### FactoryBot
```ruby
# spec/factories/predictions.rb
FactoryBot.define do
  factory :prediction do
    title { "Sample Prediction" }
    statement { "Something will happen" }
    confidence { 50 }
    tier { 1 }
    status { "active" }
    target_date { 1.year.from_now }
    
    trait :evaluated do
      status { "evaluated" }
      accuracy { 75 }
    end
  end
end

# Usage:
create(:prediction)                    # Create and save
build(:prediction)                     # Build without saving
create(:prediction, :evaluated)        # With trait
create_list(:prediction, 5)           # Create 5
attributes_for(:prediction)           # Get attributes hash
```

---

## Migrations

### Common Column Types
```ruby
t.string :name              # VARCHAR(255)
t.text :description         # TEXT
t.integer :count            # INTEGER
t.bigint :big_number        # BIGINT
t.float :price              # FLOAT
t.decimal :amount, precision: 10, scale: 2  # DECIMAL
t.boolean :active, default: false           # BOOLEAN
t.date :birth_date          # DATE
t.time :start_time          # TIME
t.datetime :published_at    # DATETIME
t.timestamp :created_at     # TIMESTAMP
t.json :metadata            # JSON
t.jsonb :data               # JSONB (PostgreSQL)
t.references :user          # Creates user_id (foreign key)
```

### Migration Methods
```ruby
# Add column
add_column :predictions, :published, :boolean, default: false

# Remove column
remove_column :predictions, :published

# Rename column
rename_column :predictions, :published, :is_published

# Change column
change_column :predictions, :confidence, :float

# Add index
add_index :predictions, :status
add_index :predictions, [:user_id, :created_at]
add_index :predictions, :email, unique: true

# Add foreign key
add_foreign_key :predictions, :users

# Add reference
add_reference :predictions, :user, foreign_key: true
```

---

## Git Workflow

### Basic Commands
```bash
git status                 # Check status
git add .                  # Stage all changes
git add file.rb            # Stage specific file
git commit -m "Message"    # Commit with message
git push                   # Push to remote
git pull                   # Pull from remote

# Branches
git branch                 # List branches
git branch feature-name    # Create branch
git checkout feature-name  # Switch branch
git checkout -b new-branch # Create and switch

# Merging
git checkout main
git merge feature-name

# Module tags (for this course)
git tag module-01-complete
git push origin module-01-complete
```

### Good Commit Messages
```
Add prediction model with validations

- Validates title presence
- Validates confidence range (0-100)
- Adds active and evaluated scopes
- Full RSpec test coverage

Closes #1
```

---

## Useful Aliases

Add to `~/.zshrc`:
```bash
# Rails
alias rc='rails console'
alias rs='rails server'
alias rgm='rails generate migration'
alias rdm='rails db:migrate'
alias rdr='rails db:rollback'

# Bundle
alias be='bundle exec'
alias bi='bundle install'
alias bu='bundle update'

# RSpec
alias rspec='bundle exec rspec'

# Git
alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gl='git log --oneline --graph --decorate'
```

---

## Common Gotchas

### Remember to Restart Server
After changing:
- Routes
- Initializers
- Gemfile
- Environment config

Press `Ctrl+C` and `rails s` again.

### Rails Console Must Reload
```ruby
# After code changes in console:
reload!
```

### Strong Parameters Required
```ruby
# ❌ Won't work
@prediction = Prediction.create(params[:prediction])

# ✅ Works
@prediction = Prediction.create(prediction_params)
```

### Migrations Are Permanent
```bash
# Don't edit old migrations!
# Create new migration to change schema:
rails generate migration AddPublishedToPredictions published:boolean
```

---

## Resources

- **Rails Guides**: https://guides.rubyonrails.org
- **API Docs**: https://api.rubyonrails.org
- **RSpec**: https://rspec.info/documentation/
- **FactoryBot**: https://github.com/thoughtbot/factory_bot

---

*Last Updated*: November 21, 2025  
*For*: Rails Predictions Course
