# frozen_string_literal: true

require 'spec_helper'
require 'proxy_pac_rb/rack/proxy_pac_compressor'

RSpec.describe ProxyPacRb::Encoding do
  subject(:encoder) { Class.new { include ProxyPacRb::Encoding }.new }

  it 'keeps UTF-8 strings' do
    expect(encoder.encode('München')).to eq 'München'
  end

  it 'reads binary strings as UTF-8' do
    expect(encoder.encode('München'.b)).to eq 'München'
  end

  it 'rejects binary strings which are not valid UTF-8' do
    expect { encoder.encode("M\xFCnchen".b) }.to raise_error ::Encoding::UndefinedConversionError
  end
end

# https://github.com/feduxorg/proxy_pac_rb/issues/7
RSpec.describe 'proxy.pac with non-ASCII characters served via HTTP' do
  let(:url) { 'http://example.com/proxy.pac' }
  let(:content) do
    <<~PAC.chomp
      // Proxy für München
      function FindProxyForURL(url, host) {
        return "DIRECT";
      }
    PAC
  end

  # HTTP clients hand out response bodies tagged as binary
  before { stub_request(:get, url).to_return(body: content.b, status: 200) }

  let(:proxy_pac) { ProxyPacRb::Parser.new.parse(url) }

  it 'can be used to find a proxy' do
    expect(proxy_pac.find('http://example.org')).to eq 'DIRECT'
  end

  it 'is loaded as UTF-8' do
    expect(proxy_pac.content.encoding).to eq ::Encoding::UTF_8
  end

  it 'can be compressed' do
    ProxyPacRb::ProxyPacCompressor.new.compress(proxy_pac)

    expect(proxy_pac.content).to include 'function FindProxyForURL'
  end
end
