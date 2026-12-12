# frozen_string_literal: true

source 'https://rubygems.org'

gemspec

# JavaScript runtimes. Users of the gem install one of these themselves.
gem 'mini_racer', '~> 0.22', platforms: :ruby
gem 'therubyrhino', '~> 2.1', require: 'rhino', platforms: :jruby

group :development, :test do
  gem 'aruba', '~> 3.0', require: false
  gem 'cucumber', '~> 12.0', require: false
  gem 'fuubar', '~> 2.5', require: false
  gem 'rack', '~> 3.2'
  gem 'rack-test', '~> 2.2', require: false
  gem 'rackup', '~> 2.3', require: false
  gem 'rake', '~> 13.4', require: false
  gem 'rspec', '~> 3.13', require: false
  gem 'rubocop', '~> 1.93', require: false
  gem 'simplecov', require: false
  gem 'sinatra', '~> 4.2', require: 'sinatra/base'
  gem 'webmock', '~> 3.25', require: false
  gem 'webrick', '~> 1.9', require: false
  gem 'yard', '~> 0.9', require: false
end

group :debug do
  gem 'byebug'
  gem 'pry'
  gem 'pry-byebug', require: false
end
