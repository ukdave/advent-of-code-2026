# frozen_string_literal: true

require "day2"

RSpec.describe Day2 do
  describe "#part1" do
    test_cases = [["roygbv", 11],
                  ["vbgyor", 30],
                  ["vvvvvv", 35]]
    test_cases.each do |input, distance|
      it "returns the distance travelled" do
        expect(subject.part1(input)).to eq(distance)
      end
    end
  end

  describe "#distance" do
    it "returns the distance between two positions going through the waypoints in order" do
      expect(subject.distance("r", "y")).to eq(2)
    end

    it "wraps around" do
      expect(subject.distance("b", "o")).to eq(3)
    end

    it "returns the maximum when from and to are the same" do
      expect(subject.distance("r", "r")).to eq(6)
    end
  end
end
