require 'rails_helper'

RSpec.describe StringCalculator, type: :service do
  describe "#add" do
    it "returns 0 for empty string" do
      expect(StringCalculator.new.add("")).to eq(0)
    end

    it "returns the number itself when single number is passed" do
      expect(StringCalculator.new.add("1")).to eq(1)
    end

    it "returns sum of two numbers" do
      expect(StringCalculator.new.add("1,5")).to eq(6)
    end
  end
end