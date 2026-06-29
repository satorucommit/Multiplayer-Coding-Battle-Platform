defmodule CodingBattleWeb.LeaderboardController do
  use CodingBattleWeb, :controller

  alias CodingBattle.Game.RoomManager

  def show(conn, %{"room_id" => room_id}) do
    leaderboard = RoomManager.get_leaderboard(room_id)
    json(conn, %{leaderboard: leaderboard})
  end
end
