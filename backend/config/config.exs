import Config

config :coding_battle,
  ecto_repos: [CodingBattle.Repo],
  generators: [timestamp_type: :utc_datetime]

config :coding_battle, CodingBattleWeb.Endpoint,
  url: [host: "localhost"],
  adapter: Phoenix.Endpoint.Cowboy2Adapter,
  render_errors: [
    formats: [json: CodingBattleWeb.ErrorJSON],
    layout: false
  ],
  pubsub_server: CodingBattle.PubSub,
  live_view: [signing_salt: "secret_salt"]

config :logger, :console,
  format: "$time $metadata[$level] $message\n",
  metadata: [:request_id]

config :phoenix, :json_library, Jason

config :coding_battle, :executor_url, "http://localhost:3000"

import_config "#{config_env()}.exs"
