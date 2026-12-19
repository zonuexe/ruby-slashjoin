# frozen_string_literal: true

require_relative 'lib/slashjoin/version'

Gem::Specification.new do |spec|
  spec.name         = 'slashjoin'
  spec.version      = Slashjoin::VERSION
  spec.authors      = ['USAMI Kenta']
  spec.email        = ['tadsan@zonu.me']
  spec.summary      = 'Join file or URI paths with the / operator using Refinements'
  spec.description  = 'Adds String#/ and URI::Generic#/ via Refinements to join file or URI paths, inspired by MortScript.'
  spec.homepage     = 'https://github.com/zonuexe/ruby-slashjoin'
  spec.license      = 'WTFPL'

  spec.required_ruby_version = '>= 3.2.0'

  spec.files = Dir.chdir(__dir__) do
    `git ls-files -z`.split("\x0").select do |f|
      File.file?(f) &&
        File.expand_path(f) != __FILE__ &&
        !f.start_with?('spec/', '.git')
    end
  end
  spec.require_paths = ['lib']
end
