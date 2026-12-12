# frozen_string_literal: true

require 'aruba/rspec'

Aruba.configure do |config|
  # specs pass the absolute path of files to the code under test
  config.allow_absolute_paths = true
end
