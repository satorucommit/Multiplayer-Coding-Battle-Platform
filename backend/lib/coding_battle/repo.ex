defmodule CodingBattle.Repo do
  use Ecto.Repo,
    otp_app: :coding_battle,
    adapter: Ecto.Adapters.Postgres
end
