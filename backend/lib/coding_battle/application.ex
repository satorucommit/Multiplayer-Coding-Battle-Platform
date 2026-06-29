defmodule CodingBattle.Application do
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      # CodingBattle.Repo,  # Disabled for demo - using in-memory state
      {Phoenix.PubSub, name: CodingBattle.PubSub},
      CodingBattleWeb.Endpoint,
      {CodingBattle.Game.RoomSupervisor, []},
      {Registry, keys: :unique, name: CodingBattle.Game.RoomRegistry}
    ]

    opts = [strategy: :one_for_one, name: CodingBattle.Supervisor]
    Supervisor.start_link(children, opts)
  end

  @impl true
  def config_change(changed, _new, removed) do
    CodingBattleWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
