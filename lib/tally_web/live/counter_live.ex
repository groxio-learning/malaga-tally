defmodule TallyWeb.CounterLive do
  use TallyWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, count: 0)}
  end

  def handle_event("increment", _params, socket) do
    {:noreply, update(socket, :count, &(&1 + 1))}
  end

  def handle_event("decrement", _params, socket) do
    {:noreply, update(socket, :count, &(&1 - 1))}
  end

  def render(assigns) do
    ~H"""
    <div class="flex flex-col items-center gap-6 mt-20">
      <h1 class="text-4xl font-bold">{@count}</h1>
      <div class="flex gap-4">
        <button phx-click="decrement" class="btn btn-outline">-</button>
        <button phx-click="increment" class="btn btn-primary">+</button>
      </div>
    </div>
    """
  end
end
