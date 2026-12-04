# frozen_string_literal: true

require "day4"

RSpec.describe Day4 do
  describe "#part1" do
    let(:input) do
      <<~INPUT
        rgbrgbrgbr
        ?rv
        o??v???y
        ??bg?v??
        ??b?????
        ???
      INPUT
    end

    it "returns the sum of the minimum instruction counts for all barcodes" do
      expect(subject.part1(input)).to eq(16)
    end
  end

  describe "#part2" do
    let(:input) do
      <<~INPUT
        rro??
        ?g
        ?g???
        ??r?????
        ??g?
        ??
        yy?v?o
        ???v
        b?g??
        ?y??v?or
        ????r?o
        ??
        ?????
        ?r??v?r
      INPUT
    end

    it "returns the minimum instruction count for a single giant barcode formed by concatenating the input lines" do
      expect(subject.part2(input)).to eq(16)
    end
  end

  describe "#minimum_instruction_count" do
    test_cases = [["rgbrgbrgbr", 3],
                  ["?rv", 2],
                  ["o??v???y", 5],
                  ["??bg?v??", 4],
                  ["??b?????", 1],
                  ["???", 1]]
    test_cases.each do |barcode, count|
      it "returns a minimum instruction count of #{count} for #{barcode}" do
        expect(subject.minimum_instruction_count(barcode)).to eq(count)
      end
    end
  end

  describe "#split_into_rows" do
    it "splits a barcode into evenly sized rows" do
      expect(subject.split_into_rows("rgbrgbrgb", 3)).to eq([%w[r g b],
                                                             %w[r g b],
                                                             %w[r g b]])
    end

    it "allows a short final row when the barcode is not an exact multiple" do
      expect(subject.split_into_rows("rgbrgbrgb", 4)).to eq([%w[r g b r],
                                                             %w[g b r g],
                                                             %w[b]])
    end
  end

  describe "#columns_match?" do
    it "returns true when every value in each column matches" do
      rows = [%w[r g b],
              %w[r g b],
              %w[r g b]]
      expect(subject.columns_match?(rows)).to be(true)
    end

    it "returns true when columns match after ignoring wildcard values" do
      rows = [%w[r g b],
              %w[? ? ?],
              %w[r g b]]
      expect(subject.columns_match?(rows)).to be(true)
    end

    it "returns true for matching columns with when there is a short final row" do
      rows = [%w[r g b],
              %w[r g b],
              %w[r]]
      expect(subject.columns_match?(rows)).to be(true)
    end

    it "returns false when a column contains differing values" do
      rows = [%w[r g],
              %w[b r],
              %w[g b]]
      expect(subject.columns_match?(rows)).to be(false)
    end
  end
end
