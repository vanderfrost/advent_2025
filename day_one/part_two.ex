defmodule Advent2025.DayOne.PartTwo do
  @dial_start_pos 50
  @dial_size 100

  def part_two(input) do
    instructions = parse_input(input)
    password = compute_password(instructions)

    password
  end

  # same from part one
  defp parse_input(input) do
    lines = String.split(input, "\n", trim: true)

    Enum.map(lines, fn line ->
      direction = String.first(line)
      distance = String.slice(line, 1..-1//1) |> String.to_integer()

      {direction, distance}
    end)
  end

  # same from part one
  defp rotate_dial({direction, distance}, current_pos) do
    case direction do
      "L" -> Integer.mod(current_pos - distance, @dial_size)
      "R" -> Integer.mod(current_pos + distance, @dial_size)
    end
  end

  defp compute_password(instructions) do
    {_final_pos, zero_count} =
      Enum.reduce(instructions, {@dial_start_pos, 0}, fn instruction, {current_pos, count} ->
        total_zeroes = count_zero_click(instruction, current_pos)

        new_pos = rotate_dial(instruction, current_pos)

        new_count = count + total_zeroes

        {new_pos, new_count}
      end)

    zero_count
  end

  defp count_zero_click({direction, distance}, current_pos) do
    case direction do
      "R" ->
        distance_to_zero = @dial_size - current_pos

        if distance < distance_to_zero do
          0
        else
          remaining_distance = distance - distance_to_zero
          1 + div(remaining_distance, @dial_size)
        end
      "L" ->
        distance_to_zero = if current_pos == 0, do: @dial_size, else: current_pos

        if distance < distance_to_zero do
          0
        else
          remaining_distance = distance - distance_to_zero
          1 + div(remaining_distance, @dial_size)
        end
    end
  end

end
