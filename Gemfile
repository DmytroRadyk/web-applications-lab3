source "https://rubygems.org"
ruby "~> 3.3.0"
gem "rails", "~> 8.1.4", ">= 8.1.4.1"
gem "sprockets-rails"
gem "puma", "~> 7.0"
gem "jbuilder"
gem "tzinfo-data", platforms: %i[windows jruby]
gem "devise", "~> 5.0"
gem "bootstrap", "~> 5.3"
gem "sassc-rails"
group :development, :test do
  gem "sqlite3", "~> 2.11"
  gem "brakeman", "~> 8.1", require: false
  gem "bundler-audit", "~> 0.9", require: false
end
group :production do
  gem "pg", "~> 1.5"
end
