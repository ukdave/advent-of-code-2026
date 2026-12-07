# frozen_string_literal: true

require "day5"

RSpec.describe Day5 do
  let(:input) { "[9] [*9] [/2] [1->9] [oct] [bksp]" }

  describe "#part1" do
    it "returns the sum of every number reachable in at most three button presses" do
      expect(subject.part1(input)).to eq(4268)
    end
  end

  describe "#part2" do
    it "returns the sum of every number reachable in any number of button presses with a maximum of 4 digits" do
      expect(subject.part2(input)).to eq(35_332_647)
    end
  end

  describe "#reachable_values_with_max_presses" do
    it "returns all distinct reachable values in at most the given number of button presses" do
      expect(subject.reachable_values_with_max_presses("[1] [*2]", max_presses: 3))
        .to contain_exactly(1, 2, 4, 11, 21, 22, 111)
    end
  end

  describe "#reachable_values_with_max_digits" do
    it "returns all distinct values reachable within the digit limit" do
      expect(subject.reachable_values_with_max_digits("[1] [*2] [/2]", max_digits: 1))
        .to contain_exactly(0, 1, 2, 4, 8)
    end
  end

  describe "#valid_button_sequences" do
    let(:append_button) { Day5::Button.parse("[9]") }
    let(:multiply_button) { Day5::Button.parse("[*9]") }
    let(:replace_button) { Day5::Button.parse("[1->9]") }
    let(:zero_replace_button) { Day5::Button.parse("[0->9]") }

    it "generates sequences of one to max_presses" do
      sequences = subject.valid_button_sequences([append_button, multiply_button], max_presses: 3)
      expect(sequences).to contain_exactly(
        [append_button],
        [append_button, append_button],
        [append_button, multiply_button],
        [append_button, append_button, append_button],
        [append_button, append_button, multiply_button],
        [append_button, multiply_button, append_button],
        [append_button, multiply_button, multiply_button]
      )
    end

    it "only starts sequences with buttons valid as the first press" do
      sequences = subject.valid_button_sequences(
        [multiply_button, append_button, replace_button, zero_replace_button], max_presses: 3
      )
      expect(sequences).not_to be_empty
      expect(sequences).to all(satisfy { |sequence| sequence.first.valid_first_press? })
    end
  end

  describe "#displayed_value_after" do
    it "returns a microwave's displayed value after a series of button presses" do
      buttons = [Day5::Button.parse("[9]"), Day5::Button.parse("[/2]"), Day5::Button.parse("[*9]")]
      expect(subject.displayed_value_after(buttons)).to eq(36)
    end
  end

  describe Day5::Button do
    describe ".parse" do
      it "parses an append button" do
        expect(described_class.parse("[9]")).to eq(described_class.new(:append, [9]))
      end

      it "parses a multiply button" do
        expect(described_class.parse("[*9]")).to eq(described_class.new(:multiply, [9]))
      end

      it "parses a divide button" do
        expect(described_class.parse("[/2]")).to eq(described_class.new(:divide, [2]))
      end

      it "parses a replace button" do
        expect(described_class.parse("[1->9]")).to eq(described_class.new(:replace, [1, 9]))
      end

      it "parses an octal button" do
        expect(described_class.parse("[oct]")).to eq(described_class.new(:octal, []))
      end

      it "parses a backspace button" do
        expect(described_class.parse("[bksp]")).to eq(described_class.new(:backspace, []))
      end
    end

    describe "#valid_first_press?" do
      it "returns true for append buttons" do
        expect(described_class.parse("[9]").valid_first_press?).to be(true)
      end

      it "returns true for replace buttons with a zero first argument" do
        expect(described_class.parse("[0->9]").valid_first_press?).to be(true)
      end

      it "returns false for replace buttons with a non-zero first argument" do
        expect(described_class.parse("[1->9]").valid_first_press?).to be(false)
      end

      it "returns false for other button types" do
        expect(described_class.parse("[*9]").valid_first_press?).to be(false)
      end
    end
  end

  describe Day5::Microwave do
    describe "#append" do
      it "appends A to the displayed value" do
        microwave = described_class.new(3)
        expect(microwave.append(3).value).to eq(33)
      end

      it "replaces the displayed value when zero" do
        microwave = described_class.new(0)
        expect(microwave.append(3).value).to eq(3)
      end
    end

    describe "#multiply" do
      it "multiplies the displayed value by A" do
        microwave = described_class.new(123)
        expect(microwave.multiply(11).value).to eq(1353)
      end
    end

    describe "#divide" do
      it "divides the displayed value by A, rounded down" do
        microwave = described_class.new(118)
        expect(microwave.divide(7).value).to eq(16)
      end
    end

    describe "#replace" do
      it "replaces all instances of A in the displayed value with B" do
        microwave = described_class.new(101)
        expect(microwave.replace(1, 8).value).to eq(808)
      end
    end

    describe "#octal" do
      it "replaces the displayed value with the digits of its octal representation" do
        microwave = described_class.new(123)
        expect(microwave.octal.value).to eq(173)
      end
    end

    describe "#backspace" do
      it "removes the rightmost digit of the displayed value" do
        microwave = described_class.new(26)
        expect(microwave.backspace.value).to eq(2)
      end

      it "sets the value to 0 if there was only one digit" do
        microwave = described_class.new(2)
        expect(microwave.backspace.value).to eq(0)
      end
    end

    context "when a maximum number of digits is set" do
      it "allows button presses that result in a displayed value under the maximum number of digits" do
        microwave = described_class.new(9, max_digits: 2)
        expect(microwave.append(9).value).to eq(99)
      end

      it "ignores button presses that would result in a displayed value exceeding the maximum number of digits" do
        microwave = described_class.new(9, max_digits: 1)
        expect(microwave.append(9).value).to eq(9)
      end
    end
  end
end
