# frozen_string_literal: true

SimpleCov.configure do
  skip '/features/'
  skip '/spec/'
  skip '/tmp'
  skip '/vendor'

  group 'lib', 'lib'
end
