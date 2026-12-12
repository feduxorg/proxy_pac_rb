# frozen_string_literal: true

# the linter needs to be activated before the compressor
require 'proxy_pac_rb/rack/proxy_pac_linter'
use ProxyPacRb::Rack::ProxyPacLinter

require 'proxy_pac_rb/rack/proxy_pac_compressor'
use ProxyPacRb::Rack::ProxyPacCompressor

page '*.pac', content_type: 'application/x-ns-proxy-autoconfig', layout: false

# provide an uncompressed copy of each proxy.pac for review by humans
source_dir = File.join(root, config[:source])

Dir.glob(File.join(source_dir, '**', '*.pac')).each do |f|
  relative_path = Pathname.new(f).relative_path_from(Pathname.new(source_dir)).to_s
  proxy(format('%s.raw', relative_path), "/#{relative_path}", content_type: 'text/plain', layout: false)
end
