# frozen_string_literal: true

class Day1
  def part1(input)
    product_of_most_common(input, :last)
  end

  def part2(input)
    product_of_most_common(input, :first)
  end

  private

  def product_of_most_common(input, side)
    input.lines(chomp: true)
         .tally
         .sort_by(&:last)
         .public_send(side, 3)
         .map { it.first.to_i }
         .reduce(&:*)
  end
end
