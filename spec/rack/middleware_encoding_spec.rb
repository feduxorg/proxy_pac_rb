# frozen_string_literal: true

require 'spec_helper'
require 'proxy_pac_rb/rack/proxy_pac_compressor'
require 'proxy_pac_rb/rack/proxy_pac_linter'

[ProxyPacRb::Rack::ProxyPacCompressor, ProxyPacRb::Rack::ProxyPacLinter].each do |middleware|
  RSpec.describe middleware do
    let(:pac) { %(function FindProxyForURL(url, host) {\n  return "DIRECT";\n}) }
    let(:headers) { { 'content-type' => 'application/x-ns-proxy-autoconfig' } }
    let(:app) { ->(_env) { [200, headers, body] } }
    let(:response) { described_class.new(app).call({}) }

    context 'when the body has "to_ary" which does not close it, as in rack 2' do
      let(:body) do
        Class.new(Array) do
          attr_reader :closed

          def close
            @closed = true
          end
        end.new([pac])
      end

      it 'closes the body' do
        allow(Rack).to receive(:release).and_return('2.2.17')
        response

        expect(body.closed).to be true
      end
    end

    context 'when the content is not valid UTF-8' do
      let(:body) { ["// M\xFCller\n".b, pac] }

      it 'answers with an error' do
        expect(response[0]).to eq 500
      end
    end

    context 'when the parts of the body differ in their encoding' do
      let(:body) { ["// ü\n", "// ü\n".b, pac] }

      it 'processes the content' do
        expect(response[0]).to eq 200
      end
    end
  end
end
