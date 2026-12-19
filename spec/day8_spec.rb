# frozen_string_literal: true

require "day8"

RSpec.describe Day8 do
  let(:input) do
    <<~INPUT
      Seed: abcde
      Password start: 60
      Password length: 8
    INPUT
  end

  describe "#part1" do
    it "returns the password" do
      expect(subject.part1(input)).to eq("dceacbed")
    end
  end

  describe Day8::Config do
    describe ".parse" do
      it "parses an input string" do
        expect(described_class.parse(input)).to eq(
          described_class.new("abcde", 60, 8)
        )
      end
    end
  end

  describe "#build_string" do
    it "appends reversed slices until the requested length is met or exceeded" do
      expect(subject.build_string("abcde", 68)).to eq(
        "abcdeacbedccaedebcaecdebcaaccdebcdeaccdebbedeaccdeacbedeaccdceacbedeacc"
      )
    end
  end

  describe "#append_reversed_slice" do
    it "appends the character at index 0 in reverse when step is 1" do
      expect(subject.append_reversed_slice("abcde", 1)).to eq "abcdea"
    end

    it "appends the characters at indexes 1 and 2 in reverse when step is 2" do
      expect(subject.append_reversed_slice("abcdea", 2)).to eq "abcdeacb"
    end

    it "appends the characters at indexes 2, 3 and 4 in reverse when step is 3" do
      expect(subject.append_reversed_slice("abcdeacb", 3)).to eq "abcdeacbedc"
    end
  end
end
