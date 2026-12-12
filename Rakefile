# frozen_string_literal: true

require 'bundler/gem_tasks'
require 'cucumber/rake/task'
require 'rspec/core/rake_task'
require 'rubocop/rake_task'

task default: :test

desc 'Run linter, specs and features'
task test: %w(test:rubocop test:rspec test:cucumber)

namespace :test do
  RuboCop::RakeTask.new

  RSpec::Core::RakeTask.new(:rspec)

  Cucumber::Rake::Task.new(:cucumber) do |t|
    t.profile = 'all'
  end
end
