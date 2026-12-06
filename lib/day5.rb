# frozen_string_literal: true

class Day5
  def part1(input)
    reachable_values(input).sum
  end

  def reachable_values(input)
    buttons = input.split.map { Button.parse(it) }
    valid_button_sequences(buttons).map do |button_sequence|
      displayed_value_after(button_sequence)
    end.uniq
  end

  def valid_button_sequences(buttons)
    sequences = (1..3).flat_map do |press_count|
      buttons.repeated_permutation(press_count).to_a
    end
    sequences.select { |sequence| sequence.first.valid_first_press? }
  end

  def displayed_value_after(buttons)
    buttons.reduce(Microwave.new) do |microwave, button|
      microwave.press(button)
    end.value
  end

  Button = Data.define(:operation, :arguments) do
    # rubocop:disable-next Metrics/AbcSize,Metrics/MethodLength
    def self.parse(str)
      case str
      when /\A\[(\d+)\]\z/
        new(:append, [Regexp.last_match(1).to_i])
      when /\A\[\*(\d+)\]\z/
        new(:multiply, [Regexp.last_match(1).to_i])
      when %r{\A\[/(\d+)\]\z}
        new(:divide, [Regexp.last_match(1).to_i])
      when /\A\[(\d+)->(\d+)\]\z/
        new(:replace, [Regexp.last_match(1).to_i, Regexp.last_match(2).to_i])
      when "[oct]"
        new(:octal, [])
      when "[bksp]"
        new(:backspace, [])
      else
        raise ArgumentError, "Unknown button: #{str.inspect}"
      end
    end

    def valid_first_press?
      operation == :append || (operation == :replace && arguments.first.zero?)
    end
  end

  class Microwave
    attr_reader :value

    def initialize(value = 0)
      @value = value
    end

    def press(button)
      public_send(button.operation, *button.arguments)
    end

    def append(digit)
      @value = (@value * 10) + digit
      self
    end

    def multiply(a)
      @value *= a
      self
    end

    def divide(a)
      @value /= a
      self
    end

    def replace(from_digit, to_digit)
      @value = @value.to_s.tr(from_digit.to_s, to_digit.to_s).to_i
      self
    end

    def octal
      @value = @value.to_s(8).to_i
      self
    end

    def backspace
      @value /= 10
      self
    end
  end
end
