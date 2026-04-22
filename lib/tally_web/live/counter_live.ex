defmodule TallyWeb.CounterLive do
  use TallyWeb, :live_view

  alias Tally.Counter
  import TallyWeb.CounterComponent

  def mount(_params, _session, socket) do
    {:ok, assign(socket, count: Counter.new())}
  end

  def handle_event("increment", _params, socket) do
    {:noreply, update(socket, :count, &Counter.inc/1)}
  end

  def handle_event("decrement", _params, socket) do
    {:noreply, update(socket, :count, &Counter.inc(&1, -1))}
  end

  def render(assigns) do
    ~H"""
    <div class="flex flex-col items-center gap-6 mt-20">
      <.counter count={@count} />
    </div>
    """
  end
end
