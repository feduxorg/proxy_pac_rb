# frozen_string_literal: true

module ProxyPacRb
  module Rack
    # Shared request handling of the rack middlewares
    #
    # Including classes need to define "#process(status, content)" returning the
    # new status and content, and the attributes "app", "enabled" and "loader".
    module Middleware
      def call(env)
        status, headers, body = app.call(env)

        # pass through untouched - the server takes care of closing the body
        return [status, headers, body] if enabled == false || !proxy_pac?(headers)

        status, content = process(status, read(body))
        update_content_length(headers, content)

        [status, headers, [content]]
      end

      private

      # Header names are lower case since rack 3, but not before
      def header_name(headers, name)
        headers.keys.find { |key| key.casecmp?(name) }
      end

      def proxy_pac?(headers)
        key = header_name(headers, 'content-type')

        !key.nil? && headers[key].to_s.include?('application/x-ns-proxy-autoconfig')
      end

      # The response body is always the content of a proxy.pac - never treat it
      # as a path or url to load it from
      def string_to_proxy_pac(content)
        proxy_pac = ProxyPacFile.new(source: content)
        loader.load(proxy_pac)
        proxy_pac.readable = true

        proxy_pac
      end

      def read(body)
        # rack 3: "to_ary" closes the body itself
        return join(body.to_ary) if ::Rack.release >= '3' && body.respond_to?(:to_ary)

        read_and_close(body)
      end

      def read_and_close(body)
        # "body" only needs to respond to "each", "map" might not be available
        # "body" only needs to respond to "each"
        join(body.enum_for(:each).to_a)
      ensure
        body.close if body.respond_to?(:close)
      end

      # parts might differ in their encoding, so join them byte wise
      def join(parts)
        parts.map(&:b).join
      end

      def update_content_length(headers, content)
        key = header_name(headers, 'content-length')

        headers[key] = content.bytesize.to_s if key
      end
    end
  end
end
