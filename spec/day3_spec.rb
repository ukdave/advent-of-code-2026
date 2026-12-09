# frozen_string_literal: true

require "day3"

RSpec.describe Day3 do
  describe "#part1" do
    context "when the maps contain 1 square" do
      let(:maps) do
        <<~MAPS
          #...#
          .....
          .....
          .....
          #...#

          .#..#
          .....
          .....
          .#..#
          .....

          .....
          .....
          .##..
          .##..
          .....

          #.###
          .##.#
          ##.##
          .#.#.
          .##.#
        MAPS
          .split("\n\n")
      end

      it "returns 1" do
        maps.each do |map|
          expect(subject.part1(map)).to eq(1)
        end
      end
    end

    context "when the maps contain 2 squares" do
      let(:maps) do
        <<~MAPS
          #..#
          .##.
          .##.
          #..#

          #...#
          .....
          ..#.#
          .....
          #.#.#

          #...#..
          .......
          ..#...#
          .......
          #...#..
          .......
          ..#...#

          .##..
          .##.#
          .....
          #.##.
          ..##.
        MAPS
          .split("\n\n")
      end

      it "returns 2" do
        maps.each do |map|
          expect(subject.part1(map)).to eq(2)
        end
      end
    end

    context "when the maps contain 5 squares (four small and one large)" do
      let(:map) do
        <<~MAP
          #.#.#
          .....
          #.#.#
          .....
          #.#.#
        MAP
      end

      it "returns 5" do
        expect(subject.part1(map)).to eq(5)
      end
    end

    context "when every position in the grid contains a tree" do
      let(:map) do
        <<~MAP
          #####
          #####
          #####
          #####
          #####
        MAP
      end

      it "returns 30" do
        expect(subject.part1(map)).to eq(30)
      end
    end
  end

  describe "#part2" do
    context "when the maps contain 1 non-rotated square" do
      let(:maps) do
        <<~MAPS
          #...#
          .....
          .....
          .....
          #...#
        MAPS
          .split("\n\n")
      end

      it "returns 1" do
        maps.each do |map|
          expect(subject.part2(map)).to eq(1)
        end
      end
    end

    context "when the maps contain 1 rotated square" do
      let(:maps) do
        <<~MAPS
          .#...
          ....#
          .....
          #....
          ...#.

          ..#..
          .....
          #...#
          .....
          ..#..

          ....#..
          .......
          #......
          .......
          ......#
          .......
          ..#....
        MAPS
          .split("\n\n")
      end

      it "returns 1" do
        maps.each do |map|
          expect(subject.part2(map)).to eq(1)
        end
      end
    end

    context "when the maps contains 6 non-rotated squares" do
      let(:map) do
        <<~MAP
          #..#..#
          .......
          .......
          #..#..#
          .......
          .......
          #..#..#
        MAP
      end

      it "returns 6" do
        expect(subject.part2(map)).to eq(6)
      end
    end

    context "when the maps contain 6 rotated squares" do
      let(:map) do
        <<~MAP
          ..#....
          ....#..
          .#....#
          ...#...
          #....#.
          ..#....
          ....#..
        MAP
      end

      it "returns 6" do
        expect(subject.part2(map)).to eq(6)
      end
    end
  end

  describe Day3::Map do
    subject(:map) { described_class.new(input) }

    let(:input) do
      <<~MAP
        #.#..
        .#.#.
        #.#.#
        .....
      MAP
    end

    describe "#at" do
      it "returns the character at the given position" do
        expect(map.at(0, 0)).to eq("#")
        expect(map.at(1, 2)).to eq(".")
        expect(map.at(4, 3)).to eq(".")
      end

      it "returns nil for a position outside the map" do
        expect(map.at(-1, 0)).to be_nil
        expect(map.at(0, -1)).to be_nil
        expect(map.at(5, 0)).to be_nil
        expect(map.at(0, 4)).to be_nil
      end
    end

    describe "#tree?" do
      it "returns true at a tree" do
        expect(map.tree?(0, 0)).to be true
        expect(map.tree?(4, 2)).to be true
      end

      it "returns false at an empty position or outside the map" do
        expect(map.tree?(1, 0)).to be false
        expect(map.tree?(5, 0)).to be false
      end
    end

    describe "#square?" do
      it "returns true when all four corners contain trees" do
        expect(map.square?(0, 0, 2)).to be true
      end

      it "returns false when a corner is empty" do
        expect(map.square?(0, 0, 1)).to be false
      end

      it "returns false when the square extends outside the map" do
        expect(map.square?(2, 2, 3)).to be false
      end
    end

    describe "#rotated_square?" do
      let(:input) do
        <<~MAP
          .#...
          ....#
          .....
          #....
          ...#.
        MAP
      end

      it "returns true when all four rotated corners contain trees" do
        expect(map.rotated_square?(1, 0, 3, 1)).to be true
      end

      it "returns false when a corner does not contain a tree" do
        expect(map.rotated_square?(1, 0, 2, 1)).to be false
      end

      it "returns false when the square extends outside the map" do
        expect(map.rotated_square?(1, 0, 4, 1)).to be false
      end

      it "returns false for a zero-length side" do
        expect(map.rotated_square?(1, 0, 0, 0)).to be false
      end
    end

    describe "#width" do
      it "returns the number of columns" do
        expect(map.width).to eq(5)
      end
    end

    describe "#height" do
      it "returns the number of rows" do
        expect(map.height).to eq(4)
      end
    end
  end
end
