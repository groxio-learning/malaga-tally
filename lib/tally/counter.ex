defmodule Tally.Counter do
  def new(input \\ "0")

  def new(input) when is_binary(input) do
    case Integer.parse(input) do
      {n, _} -> n
      :error -> 0
    end
  end

  def new(_), do: 0

  def inc(acc, value \\ 1), do: acc + value

  def show(acc), do: "The ants-ARRR is #{acc}"
end
