# frozen_string_literal: true

class Day5
  def part1(input)
    reachable_values_with_max_presses(input, max_presses: 3).sum
  end

  def part2(input)
    reachable_values_with_max_digits(input, max_digits: 4).sum
  end

  def reachable_values_with_max_presses(input, max_presses:)
    buttons = input.split.map { Button.parse(it) }
    valid_button_sequences(buttons, max_presses:).map do |button_sequence|
      displayed_value_after(button_sequence)
    end.uniq
  end

  # rubocop:disable-next Metrics/MethodLength
  def reachable_values_with_max_digits(input, max_digits:)
    buttons = input.split.map { Button.parse(it) }

    reachable_values = Set[0]
    pending_values = [0]

    # Starting with 0, try every button on each discovered value. Push new unseen values onto the stack,
    # and stop once the stack is empty.
    until pending_values.empty?
      value = pending_values.pop
      buttons.each do |button|
        microwave = Microwave.new(value, max_digits:)
        next_value = microwave.press(button).value
        next if next_value == value

        pending_values << next_value if reachable_values.add?(next_value)
      end
    end

    reachable_values
  end

  def valid_button_sequences(buttons, max_presses:)
    sequences = (1..max_presses).flat_map do |press_count|
      buttons.repeated_permutation(press_count).to_a
    end
    sequences.select { |sequence| sequence.first.valid_first_press? }
  end

  def displayed_value_after(buttons, max_digits: nil)
    buttons.reduce(Microwave.new(max_digits:)) do |microwave, button|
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

    def initialize(initial_value = 0, max_digits: nil)
      @max_value = (10**max_digits) - 1 if max_digits
      self.value = initial_value
    end

    def press(button)
      public_send(button.operation, *button.arguments)
    end

    def append(digit)
      self.value = (@value * 10) + digit
      self
    end

    def multiply(a)
      self.value *= a
      self
    end

    def divide(a)
      self.value /= a
      self
    end

    def replace(from_digit, to_digit)
      self.value = @value.to_s.tr(from_digit.to_s, to_digit.to_s).to_i
      self
    end

    def octal
      self.value = @value.to_s(8).to_i
      self
    end

    def backspace
      self.value /= 10
      self
    end

    def value=(new_value)
      @value = new_value if @max_value.nil? || new_value <= @max_value
    end
  end
end
