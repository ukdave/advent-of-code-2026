# frozen_string_literal: true

class Day8
  def part1(input)
    config = Config.parse(input)
    generate_password(config.seed, config.password_start, config.password_length)
  end

  Config = Data.define(:seed, :password_start, :password_length) do
    def self.parse(input)
      config = input.lines(chomp: true).to_h do |line|
        key, value = line.split(": ", 2)
        [key, Integer(value, exception: false) || value]
      end
      new(config["Seed"], config["Password start"], config["Password length"])
    end
  end

  def generate_password(seed, start, length)
    build_string(seed, start + length)[start - 1, length]
  end

  def build_string(seed, length)
    (1..).reduce(seed) do |result, step|
      break result if result.length >= length

      append_reversed_slice(result, step)
    end
  end

  def append_reversed_slice(str, step)
    str + str[step - 1, step].reverse
  end
end
