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

  describe "#part2" do
    test_cases = [["rybryb", 32],
                  ["vrvbvg", 33],
                  ["groovyyoyo", 55],
                  ["roygbvroygbvroygbv", 103]]
    test_cases.each do |input, distance|
      it "returns the maximum distance possible by rearranging the program (input)" do
        expect(subject.part2(input)).to eq(distance)
      end
    end
  end

  describe "#sort_by_max_distance" do
    test_cases = [%w[rybryb rrbbyy],
                  %w[vrvbvg rvvvbg]]
    test_cases.each do |input, output|
      it "returns the program (input) sorted to give the maximum distance" do
        expect(subject.sort_by_max_distance(input)).to eq(output)
      end
    end
  end
end
