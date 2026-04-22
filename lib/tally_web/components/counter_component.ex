defmodule TallyWeb.CounterComponent do
  use TallyWeb, :html

  alias Tally.Counter

  attr :count, :integer, required: true

  def counter(assigns) do
    ~H"""
    <div>
      <h1 class="text-4xl font-bold">{Counter.show(@count)}</h1>
      <div class="flex gap-4">
        <button phx-click="decrement" class="btn btn-outline">-</button>
        <button phx-click="increment" class="btn btn-primary">+</button>
      </div>
    </div>
    """
  end
end
