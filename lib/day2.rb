# frozen_string_literal: true

class Day2
  WAYPOINTS = %w[r o y g b v].freeze

  def part1(input)
    "r#{input.chomp}".each_char
                     .each_cons(2)
                     .sum { |from, to| distance(from, to) }
  end

  def distance(from, to)
    result = (WAYPOINTS.index(to) - WAYPOINTS.index(from)) % WAYPOINTS.length
    result.zero? ? WAYPOINTS.length : result
  end
end
