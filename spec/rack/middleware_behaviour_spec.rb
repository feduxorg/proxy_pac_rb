# frozen_string_literal: true

require 'spec_helper'
require 'proxy_pac_rb/rack/proxy_pac_compressor'
require 'proxy_pac_rb/rack/proxy_pac_linter'

[ProxyPacRb::Rack::ProxyPacCompressor, ProxyPacRb::Rack::ProxyPacLinter].each do |middleware|
  RSpec.describe middleware do
    let(:body) { StringIO.new(content) }
    let(:content) { %(function FindProxyForURL(url, host) {\n  // comment\n  return "DIRECT";\n}) }
    let(:headers) { { 'content-type' => content_type } }
    let(:app) { ->(_env) { [200, headers, body] } }
    let(:response) { described_class.new(app).call({}) }

    context 'when the response is no proxy.pac' do
      let(:content_type) { 'text/html' }

      it 'does not close the body, which is still to be sent by the server' do
        expect(response[2]).not_to be_closed
      end
    end

    context 'when the response is a proxy.pac' do
      let(:content_type) { 'application/x-ns-proxy-autoconfig' }

      it 'closes the consumed body' do
        response

        expect(body).to be_closed
      end

      context 'with lower case headers as required by rack 3' do
        let(:content) { 'function FindProxyForURL(' }

        it 'processes the proxy.pac' do
          expect(response[0]).to eq 500
        end
      end

      context 'when the body looks like the path to a file' do
        let(:content) { File.expand_path('../../README.md', __dir__) }

        it 'does not read that file' do
          expect(response[2].join).not_to include 'Proxy Pac Rb'
        end
      end

      context 'with a content-length header' do
        let(:headers) { { 'content-type' => content_type, 'content-length' => content.bytesize.to_s } }

        it 'keeps the content-length in line with the content' do
          expect(response[1]['content-length']).to eq response[2].join.bytesize.to_s
        end
      end
    end
  end
end
