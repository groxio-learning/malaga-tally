defmodule TallyWeb.CounterComponent do
  use TallyWeb, :html

  alias Tally.Counter

  attr :count, :integer, required: true

  def counter(assigns) do
    ~H"""
    <div>
      <h1 class="text-4xl font-bold">{Counter.show(@count)}</h1>
      <div class="flex gap-4">
        <button phx-click="decrement" phx-value-component="counter" class="btn btn-outline">-</button>
        <button phx-click="increment" phx-value-component="counter" class="btn btn-primary">+</button>
      </div>
    </div>
    """
  end

  def handle_event("increment", _params, socket) do
    assign(socket, count: Counter.inc(socket.assigns.count))
  end

  def handle_event("decrement", _params, socket) do
    assign(socket, count: Counter.inc(socket.assigns.count, -1))
  end

  def mount(socket) do
    assign(socket, count: Counter.new())
  end
end
