defmodule CodingBattleWeb.Router do
  use CodingBattleWeb, :router

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/api", CodingBattleWeb do
    pipe_through :api

    post "/rooms", RoomController, :create
    get "/rooms", RoomController, :index
    get "/rooms/:id", RoomController, :show
    
    get "/problems", ProblemController, :index
    get "/problems/:id", ProblemController, :show
    
    post "/execute", ExecutionController, :execute
  end
end
