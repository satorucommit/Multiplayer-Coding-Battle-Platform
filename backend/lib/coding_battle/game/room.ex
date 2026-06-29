defmodule CodingBattle.Game.Room do
  defstruct [
    :id,
    :name,
    :status,
    :max_players,
    :current_problem,
    players: [],
    created_at: nil
  ]

  def new(id, name, max_players \\ 10) do
    %__MODULE__{
      id: id,
      name: name,
      status: :waiting,
      max_players: max_players,
      created_at: DateTime.utc_now()
    }
  end

  def add_player(%__MODULE__{players: players} = room, player) do
    %{room | players: [player | players]}
  end

  def remove_player(%__MODULE__{players: players} = room, username) do
    %{room | players: Enum.reject(players, &(&1.username == username))}
  end

  def is_full?(%__MODULE__{players: players, max_players: max}) do
    length(players) >= max
  end
end
