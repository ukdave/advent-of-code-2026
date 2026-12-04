# frozen_string_literal: true

class Day4
  def part1(input)
    input.each_line(chomp: true).sum do |barcode|
      minimum_instruction_count(barcode)
    end
  end

  def part2(input)
    barcode = input.delete("\n")
    minimum_instruction_count(barcode)
  end

  def minimum_instruction_count(barcode)
    (1..barcode.length).find do |slice_size|
      rows = split_into_rows(barcode, slice_size)
      columns_match?(rows)
    end
  end

  def split_into_rows(barcode, slice_size)
    barcode.chars.each_slice(slice_size).to_a
  end

  def columns_match?(rows)
    (0...rows[0].length).all? do |column_idx|
      column_values = rows.map { |row| row[column_idx] }
      column_values.reject { |v| v.nil? || v == "?" }.uniq.length <= 1
    end
  end
end
