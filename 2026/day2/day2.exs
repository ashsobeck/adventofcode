pos = ["r", "o", "y", "g", "b", "v"]

hops =
  File.read!("day2.txt")
  |> String.trim_trailing("\n")
  |> String.split("", trim: true)

IO.inspect(hops)

ans =
  hops
  |> Enum.reduce([{0, "r"}], fn x, acc ->
    sum = elem(hd(acc), 0)
    IO.inspect(hd(acc))
    idx_n = Enum.find_index(pos, fn n -> x == n end)
    idx_c = Enum.find_index(pos, fn x -> x == elem(hd(acc), 1) end)

    cond do
      idx_n > idx_c -> [{sum + (idx_n - idx_c), x} | acc]
      idx_n <= idx_c -> [{sum + (Enum.count(pos) - idx_c + idx_n), x} | acc]
    end
  end)

IO.inspect(hd(ans))
