defmodule NarratorWeb.PageController do
  use NarratorWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
