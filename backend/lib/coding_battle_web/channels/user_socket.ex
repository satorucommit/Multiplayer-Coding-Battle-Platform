defmodule CodingBattleWeb.UserSocket do
  use Phoenix.Socket

  channel "room:*", CodingBattleWeb.GameChannel

  @impl true
  def connect(%{"username" => username}, socket, _connect_info) do
    {:ok, assign(socket, :username, username)}
  end

  def connect(_params, _socket, _connect_info) do
    :error
  end

  @impl true
  def id(socket), do: "user_socket:#{socket.assigns.username}"
end
