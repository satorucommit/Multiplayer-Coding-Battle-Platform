defmodule CodingBattleWeb.RoomController do
  use CodingBattleWeb, :controller

  def create(conn, %{"name" => name}) do
    room_id = UUID.uuid4()
    
    json(conn, %{
      id: room_id,
      name: name,
      status: "waiting",
      created_at: DateTime.utc_now()
    })
  end

  def index(conn, _params) do
    # In production, fetch from database
    rooms = []
    json(conn, %{rooms: rooms})
  end

  def show(conn, %{"id" => id}) do
    json(conn, %{
      id: id,
      name: "Room #{id}",
      status: "waiting"
    })
  end
end
