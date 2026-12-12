# frozen_string_literal: true

require 'spec_helper'

RSpec.describe ProxyPacRb::Encoding do
  subject(:encoder) { Class.new { include ProxyPacRb::Encoding }.new }

  it 'reads US-ASCII tagged strings as UTF-8, as returned by File.read in the C locale' do
    expect(encoder.encode('München'.dup.force_encoding('US-ASCII'))).to eq 'München'
  end

  it 'rejects invalid UTF-8 strings' do
    expect { encoder.encode("M\xFCnchen") }.to raise_error Encoding::UndefinedConversionError
  end
end

RSpec.describe ProxyPacRb::Parser do
  it 'reports a binary proxy.pac with non-ASCII characters and an error as invalid' do
    source = %(// ü\nfunction FindProxyForURL(url, host) {\n  return bär;\n}).b

    proxy_pac = described_class.new.parse(source)

    expect(proxy_pac).not_to be_valid
  end

  it 'accepts binary urls with non-ASCII characters' do
    proxy_pac = described_class.new.parse('function FindProxyForURL(url, host) { return "DIRECT"; }')

    expect(proxy_pac.javascript.FindProxyForURL('http://bücher.de'.b, 'bücher.de'.b)).to eq 'DIRECT'
  end
end
