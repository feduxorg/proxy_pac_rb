# frozen_string_literal: true
require 'proxy_pac_rb'
require 'rack'
require 'proxy_pac_rb/rack/middleware'

module ProxyPacRb
  module Rack
    # Rack Middleware to lint proxy pac
    #
    # @example Sinatra's <server>.rb
    # require 'proxy_pac_rb/rack/proxy_pac_linter'
    # use ProxyPacRb::Rack::ProxyPacLinter
    #
    # @example Rack's config.ru
    # require 'proxy_pac_rb/rack/proxy_pac_linter'
    # use ProxyPacRb::Rack::ProxyPacLinter
    #
    # @example Middleman's config.rb
    # require 'proxy_pac_rb/rack/proxy_pac_linter'
    # use ProxyPacRb::Rack::ProxyPacLinter
    class ProxyPacLinter
      include Middleware

      private

      attr_reader :app, :linter, :loader, :enabled

      public

      def initialize(
        app,
        enabled: true
      )
        @app     = app
        @linter  = ProxyPacRb::ProxyPacLinter.new(silent: true)
        @loader  = ProxyPacRb::ProxyPacStringLoader.new
        @enabled = enabled
      end

      private

      def process(status, content)
        proxy_pac = string_to_proxy_pac(content)

        linter.lint(proxy_pac)

        return [status, content] if proxy_pac.valid?

        [500, proxy_pac.message]
      rescue StandardError => e
        [500, e.message]
      end
    end
  end
end
