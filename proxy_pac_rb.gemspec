# frozen_string_literal: true

require_relative 'lib/proxy_pac_rb/version'

Gem::Specification.new do |spec|
  spec.name        = 'proxy_pac_rb'
  spec.version     = ProxyPacRb::VERSION
  spec.authors     = ['feduxorg']
  spec.email       = ['maxmeyer@users.noreply.github.com']
  spec.homepage    = 'https://github.com/feduxorg/proxy_pac_rb'
  spec.summary     = 'Compress, lint and parse proxy auto-config files from commandline, rack-compatible applications and custom ruby code.'
  spec.description = <<~DESC
    "proxy_pac_rb" is a gem to compress, lint and parse proxy auto-config files. It comes with a cli program, some rack middlewares and can be used from within ruby scripts as well. "proxy_pac_rb" uses a JavaScript runtime to evaluate a proxy auto-config file the same way a browser does to determine what proxy (if any at all) should a program use to connect to a server. You must install one of the supported JavaScript runtimes: mini_racer (MRI) or therubyrhino (JRuby).
  DESC

  spec.license  = 'MIT'
  spec.metadata = {
    'source_code_uri' => spec.homepage,
    'changelog_uri' => "#{spec.homepage}/blob/master/History.md",
    'rubygems_mfa_required' => 'true'
  }

  spec.files         = `git ls-files -z`.split("\x0").reject { |f| f.match?(%r{\A(\.|spec/|features/|tmp/|doc/|config/|Dockerfile|AGENTS\.md|REQUIREMENT\.md|cucumber\.yml|script/)}) }
  spec.bindir        = 'bin'
  spec.executables   = ['pprb']
  spec.require_paths = ['lib']

  spec.required_ruby_version = '>= 3.3'

  spec.add_dependency 'activesupport', '>= 7.2', '< 9'
  spec.add_dependency 'addressable', '~> 2.8'
  spec.add_dependency 'contracts', '~> 0.17'
  spec.add_dependency 'excon', '~> 1.3'
  spec.add_dependency 'terser', '~> 1.2'
  spec.add_dependency 'thor', '~> 1.5'
end
