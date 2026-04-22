defmodule TallyWeb.PageController do
  use TallyWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
