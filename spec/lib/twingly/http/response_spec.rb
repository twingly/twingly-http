# frozen_string_literal: true

RSpec.describe Twingly::HTTP::Response do
  [
    [199, false, false],
    [200, true, false],
    [204, true, false],
    [299, true, false],
    [300, false, true],
    [304, false, true],
    [399, false, true],
    [400, false, false],
    [nil, false, false],
  ].each do |code, ok, redirect|
    it "classifies status #{code.inspect}" do
      response = described_class.new(status: code)

      expect(response.ok?).to be(ok)
      expect(response.redirect?).to be(redirect)
    end
  end
end
