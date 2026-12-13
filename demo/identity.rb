require "active_record"
require "digest"

puts RUBY_DESCRIPTION
puts "Bundler #{Bundler::VERSION}, Minitest #{Gem.loaded_specs.fetch("minitest").version}"
%w[activerecord activemodel activesupport railties].each do |name|
  spec = Gem.loaded_specs.fetch(name)
  puts "#{spec.full_name} from #{spec.full_gem_path}"
end
constructor = Arel::Table.instance_method(:initialize)
file, line = constructor.source_location
abort "Expected packaged Arel" unless file == File.join(Gem.loaded_specs.fetch("activerecord").full_gem_path, "lib/arel/table.rb")
puts "#{file}:#{line} SHA256 #{Digest::SHA256.file(file)}"
puts File.readlines(file)[line - 1].strip
puts "Scheduler SHA256 #{Digest::SHA256.file("test/lib/heya/campaigns/scheduler_test.rb")}"
