# frozen_string_literal: true

require 'spec_helper'

RSpec.describe ProxyPacRb::ProxyPacUriLoader do
  let(:url) { 'http://example.com/proxy.pac' }
  let(:target) { 'http://example.com/new.pac' }
  let(:content) { 'function FindProxyForURL(url, host) { return "DIRECT"; }' }
  let(:proxy_pac) { ProxyPacRb::ProxyPacFile.new(source: url) }

  before do
    stub_request(:get, url).to_return(status: 302, headers: { 'Location' => target })
    stub_request(:get, target).to_return(status: 200, body: content)
  end

  it 'follows redirects' do
    described_class.new.load(proxy_pac)

    expect(proxy_pac.content).to eq content
  end

  it 'does not change the global excon configuration' do
    expect { described_class.new.load(proxy_pac) }.not_to(change { Excon.defaults[:middlewares].dup })
  end
end
