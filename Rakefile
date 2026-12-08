# frozen_string_literal: true

require 'bundler/gem_tasks'
require 'rake/testtask'

# Classic API data is unreliable, so its tests live in a separate folder and can be left out
# of the default run with IGNORE_CLASSIC_TESTS=true.
CLASSIC_TESTS = 'test/blizzard/wow/classic/**/*_test.rb'

Rake::TestTask.new(:test) do |t|
  t.libs << 'test'
  t.libs << 'lib'
  t.test_files = FileList['test/**/*_test.rb'].tap do |files|
    files.exclude(CLASSIC_TESTS) if ENV['IGNORE_CLASSIC_TESTS'] == 'true'
  end
end

namespace :test do
  Rake::TestTask.new(:classic) do |t|
    t.libs << 'test'
    t.libs << 'lib'
    t.test_files = FileList[CLASSIC_TESTS]
  end
end

task default: :test

desc 'Type check the library with Steep'
task :steep do
  sh 'bundle exec rbs collection install --frozen'
  sh 'bundle exec steep check'
end
