# frozen_string_literal: true

require_relative 'lib/blizzard_api/version'

Gem::Specification.new do |spec|
  spec.name = 'blizzard_api'
  spec.version = BlizzardApi::VERSION
  spec.authors = ['Francis Schiavo']
  spec.email = ['francis@schiavo.dev']
  spec.summary = 'Unofficial Ruby client for Blizzard Entertainment API'
  spec.description = 'This is a simple interface to obtain data from Blizzard API'
  spec.homepage = 'https://github.com/francis-schiavo/blizzard_api'
  spec.license = 'MIT'
  spec.required_ruby_version = '>= 4.0'

  spec.metadata['source_code_uri'] = 'https://github.com/francis-schiavo/blizzard_api'
  spec.metadata['bug_tracker_uri'] = 'https://github.com/francis-schiavo/blizzard_api/issues'
  spec.metadata['changelog_uri'] = 'https://github.com/francis-schiavo/blizzard_api/blob/master/CHANGELOG.md'
  spec.metadata['documentation_uri'] = 'https://rubydoc.info/gems/blizzard_api'
  spec.metadata['rubygems_mfa_required'] = 'true'

  # Specify which files should be added to the gem when it is released.
  # The `git ls-files -z` loads the files in the RubyGem that have been added into git.
  spec.files = Dir.chdir(__dir__) do
    `git ls-files -z`.split("\x0").grep_v(/^(test|\..+|Rakefile|Steepfile|rbs_collection)/)
  end
  spec.bindir = 'bin'
  spec.executables = ['blizzard_api']
  spec.require_paths = ['lib']

  # irb is a bundled (not default) gem since Ruby 3.5, and the binary uses it for its interactive console.
  spec.add_dependency 'irb', '~> 1.16'
  spec.add_dependency 'redis', '>= 5.0', '< 7'
end
