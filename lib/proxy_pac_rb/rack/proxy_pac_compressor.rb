# frozen_string_literal: true
require 'proxy_pac_rb'
require 'rack'
require 'proxy_pac_rb/rack/middleware'

module ProxyPacRb
  module Rack
    # Rack Middleware to compress proxy pac
    #
    # @example Sinatra's <server>.rb
    # require 'proxy_pac_rb/rack/proxy_pac_compressor'
    # use ProxyPacRb::Rack::ProxyPacCompressor
    #
    # @example Rack's config.ru
    # require 'proxy_pac_rb/rack/proxy_pac_compressor'
    # use ProxyPacRb::Rack::ProxyPacCompressor
    #
    # @example Middleman's config.rb
    # require 'proxy_pac_rb/rack/proxy_pac_compressor'
    # use ProxyPacRb::Rack::ProxyPacCompressor
    #
    class ProxyPacCompressor
      include Middleware

      private

      attr_reader :app, :compressor, :loader, :enabled

      public

      def initialize(
        app,
        enabled: true,
        options: nil
      )
        @app        = app

        @compressor = if options.blank?
                        ProxyPacRb::ProxyPacCompressor.new
                      else
                        ProxyPacRb::ProxyPacCompressor.new(options: options)
                      end

        @loader     = ProxyPacRb::ProxyPacStringLoader.new
        @enabled    = enabled
      end

      private

      def process(status, content)
        proxy_pac = string_to_proxy_pac(content)

        compressor.compress(proxy_pac)

        [status, proxy_pac.content]
      rescue StandardError => e
        [500, e.message]
      end
    end
  end
end
