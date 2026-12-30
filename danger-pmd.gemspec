# frozen_string_literal: true

require_relative 'lib/pmd/gem_version'

Gem::Specification.new do |spec|
  spec.name = 'danger-pmd'
  spec.version = Pmd::VERSION
  spec.authors = ['Mathieu Rul']
  spec.email = ['mathroule@gmail.com']
  spec.description = 'A Danger plugin for PMD.'
  spec.summary = 'A Danger plugin for PMD (Programming Mistake Detector), see https://pmd.github.io.'
  spec.homepage = 'https://github.com/mathroule/danger-pmd'
  spec.license = 'MIT'
  spec.required_ruby_version = '>= 3.3'

  spec.metadata['homepage_uri'] = spec.homepage
  spec.metadata['changelog_uri'] = "#{spec.homepage}/releases"
  spec.metadata['rubygems_mfa_required'] = 'true'

  spec.files = Dir['lib/**/*.rb', 'LICENSE', 'README.md']
  spec.require_paths = ['lib']

  spec.add_dependency 'danger-plugin-api', '~> 1.0'
  spec.add_dependency 'oga', '~> 3.4'
end
