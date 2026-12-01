# frozen_string_literal: true

class Day1
  def part1(input)
    input.lines(chomp: true)
         .tally
         .sort_by(&:last)
         .last(3)
         .map { it.first.to_i }
         .reduce(&:*)
  end

  def part2(input)
    input.lines(chomp: true)
         .tally
         .sort_by(&:last)
         .first(3)
         .map { it.first.to_i }
         .reduce(&:*)
  end
end
