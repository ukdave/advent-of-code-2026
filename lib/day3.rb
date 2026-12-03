# frozen_string_literal: true

class Day3
  # rubocop:disable-next Metrics/MethodLength
  def part1(input)
    map = Map.new(input)
    squares = 0
    (0...(map.width - 1)).each do |x|
      (0...(map.height - 1)).each do |y|
        next unless map.tree?(x, y)

        (1...(map.width - x)).each do |size|
          squares += 1 if map.square?(x, y, size)
        end
      end
    end
    squares
  end

  class Map
    def initialize(input)
      @grid = input.lines(chomp: true).map(&:chars)
    end

    def at(x, y)
      return nil if x.negative? || x >= width ||
                    y.negative? || y >= height

      @grid[y][x]
    end

    def tree?(x, y)
      at(x, y) == "#"
    end

    def square?(x, y, size)
      tree?(x, y) && tree?(x + size, y) && tree?(x, y + size) && tree?(x + size, y + size)
    end

    def width
      @grid[0].length
    end

    def height
      @grid.length
    end
  end
end
