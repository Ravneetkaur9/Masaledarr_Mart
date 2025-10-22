source "https://rubygems.org"

# ✅ Use PostgreSQL
gem 'pg', '~> 1.1'

# ✅ Use Devise for authentication
gem 'devise'

# ✅ Use ActiveAdmin for admin dashboard
gem 'activeadmin'

# ✅ Use Sprockets for classic asset pipeline (works better with ActiveAdmin)
gem 'sprockets-rails'
gem 'sassc-rails'

# ✅ Rails framework
gem "rails", "~> 8.1.0"


# ✅ Standard Rails stack
gem "puma", ">= 5.0"
gem "jbuilder"
gem "turbo-rails"
gem "stimulus-rails"
gem "importmap-rails"

gem "solid_cache"
gem "solid_queue"
gem "solid_cable"

gem "bootsnap", require: false
gem "kamal", require: false
gem "thruster", require: false

gem "tzinfo-data", platforms: %i[ windows jruby ]

group :development, :test do
  gem "debug", platforms: %i[ mri windows ], require: "debug/prelude"
  gem "brakeman", require: false
  gem "rubocop-rails-omakase", require: false
end

group :development do
  gem "web-console"
end

group :test do
  gem "capybara"
  gem "selenium-webdriver"
end

gem 'image_processing', '~> 1.2'

