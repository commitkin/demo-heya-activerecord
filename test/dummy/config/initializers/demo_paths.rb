# Commitkin installs each build under a fresh temporary directory.
# Keep every frame and the gem version, with a stable path for comparison.
Rails.backtrace_cleaner.add_filter { |line| line.sub(%r{\A/tmp/commitkin-gem-[^/]+/gems/}, "") }
