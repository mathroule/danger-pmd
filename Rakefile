require 'bundler/gem_helper'
require 'rspec/core/rake_task'
require 'rubocop/rake_task'

# Tag releases as "1.1.0" rather than Bundler's default "v1.1.0", matching earlier tags.
Bundler::GemHelper.prepend(Module.new { def version_tag = version.to_s })
Bundler::GemHelper.install_tasks

RSpec::Core::RakeTask.new(:specs)

task default: :specs

task :spec do
  Rake::Task['specs'].invoke
  Rake::Task['rubocop'].invoke
  Rake::Task['spec_docs'].invoke
end

desc 'Run RuboCop on the lib/specs directory'
RuboCop::RakeTask.new(:rubocop) do |task|
  task.patterns = %w(lib/**/*.rb spec/**/*.rb)
end

desc 'Ensure that the plugin passes `danger plugins lint`'
task :spec_docs do
  sh 'bundle exec danger plugins lint'
end
