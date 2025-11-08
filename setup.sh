echo "Creating Rails app structure..."

# Create Rails app
rails new autodialer -d postgresql --skip-test

cd autodialer

# Add gems to Gemfile
cat >> Gemfile << 'EOF'

# Autodialer specific gems
gem 'twilio-ruby'
gem 'anthropic-sdk'
gem 'sidekiq'
gem 'kaminari'
EOF

bundle install

# Generate Call model
rails g model Call phone_number:string status:integer twilio_sid:string duration:integer picked_up:boolean notes:text

# ===========================================
# Gemfile (complete) - REPLACE YOUR EXISTING Gemfile
# ===========================================
source "https://rubygems.org"
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

ruby "3.2.2"

gem "rails", "~> 7.0.8"
gem "sprockets-rails"
gem "pg", "~> 1.1"
gem "puma", "~> 5.0"
gem "importmap-rails"
gem "turbo-rails"
gem "stimulus-rails"
gem "jbuilder"
gem "tzinfo-data", platforms: %i[ mingw mswin x64_mingw jruby ]
gem "bootsnap", require: false

# Autodialer gems
gem 'twilio-ruby', '~> 6.9'
gem 'sidekiq', '~> 7.1'
gem 'kaminari', '~> 1.2'

group :development, :test do
  gem "debug", platforms: %i[ mri mingw x64_mingw ]
end

group :development do
  gem "web-console"
end