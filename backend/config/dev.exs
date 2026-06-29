import Config

config :coding_battle, CodingBattle.Repo,
  username: "postgres",
  password: "postgres",
  hostname: "localhost",
  database: "coding_battle_dev",
  stacktrace: true,
  show_sensitive_data_on_connection_error: true,
  pool_size: 10

config :coding_battle, CodingBattleWeb.Endpoint,
  http: [ip: {0, 0, 0, 0}, port: 4000],
  check_origin: false,
  code_reloader: true,
  debug_errors: true,
  secret_key_base: "secret_key_base_for_dev_only_change_in_production",
  watchers: []

config :logger, :console, format: "[$level] $message\n"

config :phoenix, :stacktrace_depth, 20
config :phoenix, :plug_init_mode, :runtime
