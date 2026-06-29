defmodule CodingBattleWeb.GameChannelTest do
  use CodingBattleWeb.ChannelCase

  setup do
    {:ok, _, socket} =
      CodingBattleWeb.UserSocket
      |> socket("user_id", %{username: "test_user"})
      |> subscribe_and_join(CodingBattleWeb.GameChannel, "room:test")

    %{socket: socket}
  end

  test "ping replies with status ok", %{socket: socket} do
    ref = push(socket, "ping", %{"hello" => "there"})
    assert_reply ref, :ok, %{"hello" => "there"}
  end

  test "broadcasts are pushed to the client", %{socket: socket} do
    broadcast_from!(socket, "broadcast", %{"some" => "data"})
    assert_receive %Phoenix.Socket.Broadcast{event: "broadcast", payload: %{"some" => "data"}}
  end
end
