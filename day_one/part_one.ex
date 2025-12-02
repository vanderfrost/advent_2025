defmodule Advent2025.DayOne.PartOne do
  @dial_start_pos 50
  @dial_size 100

  def part_one(input) do
    instructions = parse_input(input)
    password = compute_password(instructions, @dial_start_pos)

    # elixir not having a return keyword is wild
    password
  end

  def parse_input(input) do
    # split and trim each dial instruction into list
    lines = String.split(input, "\n", trim: true)

    Enum.map(lines, fn line ->
      # extract direction (L, R)
      direction = String.first(line)
      # extract distance and convert to integer
      distance = String.slice(line, 1..-1//1) |> String.to_integer()

      # create tuple
      {direction, distance}
    end)
  end

  defp rotate_dial({direction, distance}, current_pos) do
    # adjust according to direction
    case direction do
      "L" ->
        Integer.mod(current_pos - distance, @dial_size)
      "R" ->
         Integer.mod(current_pos + distance, @dial_size)
    end

  end

  defp compute_password(instructions, start_pos) do
    {_current_pos, zero_count} =
      # goes through all instructions updating the position
      Enum.reduce(instructions, {start_pos, 0}, fn instruction, {current_pos, count} ->
        new_pos = rotate_dial(instruction, current_pos)
        new_count =
          if new_pos == 0 do
            # add to the password
            count + 1
          else
            count
          end

        {new_pos, new_count}
      end)

      # once again a return with no return smh
      zero_count
  end

end
