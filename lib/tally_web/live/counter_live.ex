defmodule TallyWeb.CounterLive do
  use TallyWeb, :live_view

  alias Tally.Counter
  alias TallyWeb.CounterComponent
  import TallyWeb.CounterComponent

  def mount(_params, _session, socket) do
    {
      :ok,
      socket
      |> CounterComponent.mount()
    }
  end

  def handle_event(event, %{"component" => "counter"}=params, socket) do
    {:noreply, CounterComponent.handle_event(event, params, socket)}
  end

  def render(assigns) do
    ~H"""
    <div class="flex flex-col items-center gap-6 mt-20">
      <.counter count={@count} />
    </div>
    """
  end
end
