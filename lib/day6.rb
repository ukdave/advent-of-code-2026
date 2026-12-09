# frozen_string_literal: true

class Day6
  def part1(input)
    connections = build_connections(input)
    find_center_id(connections)
  end

  def build_connections(input)
    connections = Hash.new { |h, k| h[k] = [] }
    input.lines.each do |line|
      ids = line.scan(/\d+/).map(&:to_i)
      ids[1..].each do |n|
        connections[ids[0]] << n
        connections[n] << ids[0]
      end
    end
    connections
  end

  def find_center_id(connections)
    while connections.length > 1
      ids_to_remove = find_corner_and_edge_ids(connections)
      connections = remove_ids(connections, ids_to_remove)
    end
    connections.keys.first
  end

  def find_corner_and_edge_ids(connections)
    connections.select { |_, v| v.length <= 3 }.keys
  end

  def remove_ids(connections, ids)
    connections.except(*ids).transform_values { |v| v - ids }
  end
end
