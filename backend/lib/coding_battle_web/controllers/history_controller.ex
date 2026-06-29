defmodule CodingBattleWeb.HistoryController do
  use CodingBattleWeb, :controller

  def index(conn, %{"user_id" => _user_id}) do
    # TODO: Implement database storage for match history
    history = []
    json(conn, %{history: history})
  end
end
