defmodule CodingBattleWeb.Endpoint do
  use Phoenix.Endpoint, otp_app: :coding_battle

  @session_options [
    store: :cookie,
    key: "_coding_battle_key",
    signing_salt: "secret_signing_salt",
    same_site: "Lax"
  ]

  socket "/socket", CodingBattleWeb.UserSocket,
    websocket: [timeout: 45_000],
    longpoll: false

  plug Plug.Static,
    at: "/",
    from: :coding_battle,
    gzip: false,
    only: CodingBattleWeb.static_paths()

  if code_reloading? do
    plug Phoenix.CodeReloader
  end

  plug Plug.RequestId
  plug Plug.Telemetry, event_prefix: [:phoenix, :endpoint]

  plug Plug.Parsers,
    parsers: [:urlencoded, :multipart, :json],
    pass: ["*/*"],
    json_decoder: Phoenix.json_library()

  plug Plug.MethodOverride
  plug Plug.Head
  plug Plug.Session, @session_options

  plug CORSPlug,
    origin: ["http://localhost:5173", "http://localhost:3000"],
    credentials: true

  plug CodingBattleWeb.Router
end
