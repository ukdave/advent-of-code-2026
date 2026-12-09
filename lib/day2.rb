# frozen_string_literal: true

class Day2
  WAYPOINTS = %w[r o y g b v].freeze

  def part1(input)
    "r#{input.chomp}".each_char
                     .each_cons(2)
                     .sum { |from, to| distance(from, to) }
  end

  def part2(input)
    sorted_input = sort_by_max_distance(input.chomp)
    part1(sorted_input)
  end

  def distance(from, to)
    result = (WAYPOINTS.index(to) - WAYPOINTS.index(from)) % WAYPOINTS.length
    result.zero? ? WAYPOINTS.length : result
  end

  def sort_by_max_distance(input)
    sort_rank = { "r" => 0, "v" => 1, "b" => 2, "g" => 3, "y" => 4, "o" => 5 }
    input.chars.sort_by { |x| sort_rank[x] }.join
  end
end
