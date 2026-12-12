# frozen_string_literal: true

require 'spec_helper'

RSpec.describe ProxyPacRb::MiniRacerRuntime do
  subject(:context) { described_class.new.compile(source) }

  context 'when javascript returns a function' do
    let(:source) { 'function f() { return function () {}; }' }

    it 'returns nil' do
      expect(context.call('f')).to be_nil
    end
  end

  context 'when javascript returns functions within arrays and objects' do
    let(:source) { 'function f() { return [function () {}, "a", { b: function () {}, c: 1 }]; }' }

    it 'omits them' do
      expect(context.call('f')).to eq ['a', { 'c' => 1 }]
    end
  end

  context 'when the script fails at runtime' do
    let(:source) { 'function f() { return unknown; }' }

    it 'raises a program error' do
      expect { context.call('f') }.to raise_error ProxyPacRb::ProgramError, /unknown is not defined/
    end
  end
end
