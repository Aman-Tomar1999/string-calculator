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

    it "returns sum of multiple numbers" do
      expect(StringCalculator.new.add("1,2,3,4")).to eq(10)
    end

    it "handles new lines as delimiters" do
      expect(StringCalculator.new.add("1\n2,3")).to eq(6)
    end

    it "supports custom delimiters" do
      expect(StringCalculator.new.add("//;\n1;2")).to eq(3)
    end

    it "raises error for negative numbers" do
      expect { StringCalculator.new.add("1,-2,3,-4") }.to raise_error("negative numbers not allowed -2,-4")
    end
  end
end
