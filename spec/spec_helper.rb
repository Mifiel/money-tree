# use the local version of the code instead of a globally installed gem
$LOAD_PATH.unshift File.expand_path("../../lib", __FILE__)

# only run coverage reports on github actions
if ENV["COVERAGE"]
  require "simplecov"
  SimpleCov.start
  if Gem::Version.new(RUBY_VERSION) < Gem::Version.new("4.0") && ENV["CODECOV_TOKEN"]
    require "codecov"
    SimpleCov.formatter = SimpleCov::Formatter::Codecov
  end
end

require "money-tree"

RSpec.configure do |config|
end
