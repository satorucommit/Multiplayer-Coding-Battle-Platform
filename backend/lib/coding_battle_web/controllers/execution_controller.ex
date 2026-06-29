defmodule CodingBattleWeb.ExecutionController do
  use CodingBattleWeb, :controller
  alias CodingBattle.Execution.CodeRunner

  def execute(conn, %{"code" => code, "language" => language, "problem_id" => problem_id}) do
    case CodeRunner.validate_code(code, language) do
      :ok ->
        case CodeRunner.execute(code, language, problem_id) do
          {:ok, result} ->
            json(conn, result)
          
          {:error, reason} ->
            conn
            |> put_status(:bad_request)
            |> json(%{error: reason})
        end
      
      {:error, reason} ->
        conn
        |> put_status(:bad_request)
        |> json(%{error: reason})
    end
  end
end
