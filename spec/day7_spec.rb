# frozen_string_literal: true

require "day7"

RSpec.describe Day7 do
  let(:input) do
    <<~INPUT
      A is at 10606,13707
      B is +17,-161 from A
      C is -91,+60 from D
      E is at 10379,13888
      G is +0,-0 from H
      SHOVEL is between F and C
      F is at 9960,13817
      D is between E and B
    INPUT
  end

  describe "#part1" do
    it "returns the coordinates of the SHOVEL" do
      expect(subject.part1(input)).to eq(Day7::Point.new(10_185, 13_797))
    end
  end

  describe Day7::Point do
    describe ".parse" do
      it "parses comma-separated coordinates" do
        expect(described_class.parse("+17,-161")).to eq(described_class.new(17, -161))
      end
    end

    describe "#+" do
      it "adds the coordinates" do
        point1 = described_class.new(17, -161)
        point2 = described_class.new(-5, 20)

        expect(point1 + point2).to eq(described_class.new(12, -141))
      end
    end

    describe "#midpoint" do
      it "returns the midpoint between the coordinates" do
        point1 = described_class.new(2, 4)
        point2 = described_class.new(8, 10)

        expect(point1.midpoint(point2)).to eq(described_class.new(5, 7))
      end
    end
  end

  describe Day7::Instruction do
    describe ".parse" do
      it "returns the parts for an at rule" do
        line = "A is at 10606,13707"
        expect(described_class.parse(line)).to eq(
          Day7::Instruction::At.new("A", Day7::Point.new(x: 10_606, y: 13_707))
        )
      end

      it "returns the parts for a relative rule" do
        line = "B is +17,-161 from A"
        expect(described_class.parse(line)).to eq(
          Day7::Instruction::Relative.new("B", Day7::Point.new(x: 17, y: -161), "A")
        )
      end

      it "returns the parts for a between rule" do
        line = "SHOVEL is between F and C"
        expect(described_class.parse(line)).to eq(
          Day7::Instruction::Between.new("SHOVEL", "F", "C")
        )
      end
    end
  end

  describe Day7::Instruction::At do
    describe "#resolve" do
      it "returns its point" do
        point = Day7::Point.new(10, 20)
        instruction = described_class.new("A", point)

        expect(instruction.resolve({})).to eq(point)
      end
    end
  end

  describe Day7::Instruction::Relative do
    describe "#resolve" do
      it "adds its offset to the referenced point" do
        reference = Day7::Instruction::At.new("A", Day7::Point.new(10, 20))
        instruction = described_class.new("B", Day7::Point.new(3, -4), "A")

        expect(instruction.resolve("A" => reference)).to eq(Day7::Point.new(13, 16))
      end
    end
  end

  describe Day7::Instruction::Between do
    describe "#resolve" do
      it "returns the midpoint between its referenced points" do
        instructions = {
          "A" => Day7::Instruction::At.new("A", Day7::Point.new(2, 4)),
          "B" => Day7::Instruction::At.new("B", Day7::Point.new(8, 10))
        }
        instruction = described_class.new("C", "A", "B")

        expect(instruction.resolve(instructions)).to eq(Day7::Point.new(5, 7))
      end
    end
  end
end
