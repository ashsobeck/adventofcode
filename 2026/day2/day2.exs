pos = ["r", "o", "y", "g", "b", "v"]

dist = fn h ->
  h
  |> Enum.reduce([{0, "r"}], fn x, acc ->
    sum = elem(hd(acc), 0)
    idx_n = Enum.find_index(pos, fn n -> x == n end)
    idx_c = Enum.find_index(pos, fn x -> x == elem(hd(acc), 1) end)

    cond do
      idx_n > idx_c -> [{sum + (idx_n - idx_c), x} | acc]
      idx_n <= idx_c -> [{sum + (Enum.count(pos) - idx_c + idx_n), x} | acc]
    end
  end)
end

hops =
  File.read!("day2.txt")
  |> String.trim_trailing("\n")
  |> String.split("", trim: true)

hops2 =
  hops
  |> Enum.sort(
    &(Enum.find_index(pos, fn n -> n == &1 end) > Enum.find_index(pos, fn m -> m == &2 end))
  )
  |> then(fn a -> Enum.split(a, Enum.find_index(a, fn n -> n == "r" end)) end)
  |> then(fn {a, b} -> b ++ a end)
  |> dist.()

IO.inspect(hd(dist.(hops)))
IO.inspect(hd(hops2))
