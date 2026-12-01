freqs =
  File.read!("day1.txt")
  |> String.split("\n", trim: true)
  |> Enum.frequencies_by(&String.to_integer/1)
  |> Enum.to_list()
  |> List.keysort(1, :desc)

mostCommonProduct =
  freqs
  |> Enum.take(3)
  |> Enum.product_by(fn {num, _f} -> num end)

leastCommonProduct =
  freqs
  |> Enum.take(-3)
  |> Enum.product_by(fn {num, _f} -> num end)

IO.puts(mostCommonProduct)
IO.puts(leastCommonProduct)
