# frozen_string_literal: true

class Day7
  def part1(input)
    instructions = input.lines.to_h do |line|
      instruction = Instruction.parse(line)
      [instruction.name, instruction]
    end

    instructions.fetch("SHOVEL").resolve(instructions)
  end

  Point = Data.define(:x, :y) do
    def self.parse(str)
      new(*str.split(",", 2).map(&:to_i))
    end

    def +(other)
      Point.new(x + other.x, y + other.y)
    end

    def midpoint(other)
      Point.new((x + other.x) / 2, (y + other.y) / 2)
    end

    def to_s
      "#{x},#{y}"
    end
  end

  module Instruction
    At = Data.define(:name, :point) do
      def resolve(_instructions)
        point
      end
    end

    Relative = Data.define(:name, :offset, :reference) do
      def resolve(instructions)
        point = instructions.fetch(reference).resolve(instructions)
        point + offset
      end
    end

    Between = Data.define(:name, :reference1, :reference2) do
      def resolve(instructions)
        point1 = instructions.fetch(reference1).resolve(instructions)
        point2 = instructions.fetch(reference2).resolve(instructions)
        point1.midpoint(point2)
      end
    end

    # rubocop:disable-next Style/SpecialGlobalVars
    def self.parse(line)
      case line
      when /^(?<name>\w+) is at (?<point>[+-]?\d+,[+-]?\d+)$/
        At.new($~[:name], Point.parse($~[:point]))
      when /^(?<name>\w+) is (?<point>[+-]?\d+,[+-]?\d+) from (?<ref>\w+)$/
        Relative.new($~[:name], Point.parse($~[:point]), $~[:ref])
      when /^(?<name>\w+) is between (?<ref1>\w+) and (?<ref2>\w+)$/
        Between.new($~[:name], $~[:ref1], $~[:ref2])
      else
        raise ArgumentError, "Can't parse line: #{line}"
      end
    end
  end
end
