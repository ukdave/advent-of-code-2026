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

  # rubocop:disable-next Metrics/AbcSize
  def sort_by_max_distance(input)
    # Selection Sort - sorts by repeatedly selecting the element with the largest distance
    # from the unsorted portion and swapping it with the first unsorted element.
    array = "r#{input}".chars

    (1...(array.length - 1)).each do |i|
      max_dist_idx = (i...array.length).max_by do |j|
        distance(array[i - 1], array[j])
      end

      array[i], array[max_dist_idx] = array[max_dist_idx], array[i]
    end

    array[1..].join
  end
end
