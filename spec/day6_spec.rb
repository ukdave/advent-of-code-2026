# frozen_string_literal: true

require "day6"

RSpec.describe Day6 do
  let(:input) do
    <<~INPUT
      7-8
      6-9,8
      1-4,6
      5-7,6,2
      9-2,4
      3-1
      8-3
    INPUT
  end

  describe "#part1" do
    it "returns the ID of the light which is exactly in the middle of the grid" do
      expect(subject.part1(input)).to eq(6)
    end
  end
end
