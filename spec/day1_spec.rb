# frozen_string_literal: true

require "day1"

RSpec.describe Day1 do
  let(:input) do
    <<~INPUT
      57
      57
      55
      57
      76
      78
      57
      45
      43
      78
      43
      76
      43
      78
      57
      45
      57
      76
      43
      43
      76
    INPUT
  end

  describe "#part1" do
    it "returns the product of the three most common IDs" do
      expect(subject.part1(input)).to eq(186_276)
    end
  end

  describe "#part2" do
    it "returns the product of the three least common IDs" do
      expect(subject.part2(input)).to eq(193_050)
    end
  end
end
