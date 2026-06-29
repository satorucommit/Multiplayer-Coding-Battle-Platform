defmodule CodingBattle.Execution.CodeRunner do
  @executor_url Application.compile_env(:coding_battle, :executor_url, "http://localhost:3000")

  def execute(code, language, problem_id) do
    payload = %{
      code: code,
      language: language,
      problem_id: problem_id
    }

    case HTTPoison.post("#{@executor_url}/execute", Jason.encode!(payload), [
      {"Content-Type", "application/json"}
    ], recv_timeout: 5000) do
      {:ok, %HTTPoison.Response{status_code: 200, body: body}} ->
        result = Jason.decode!(body)
        {:ok, %{
          output: result["output"],
          error: result["error"],
          execution_time: result["execution_time"],
          status: result["status"],
          correct: result["correct"] || false
        }}

      {:ok, %HTTPoison.Response{status_code: status_code, body: body}} ->
        {:error, "Executor returned #{status_code}: #{body}"}

      {:error, %HTTPoison.Error{reason: reason}} ->
        {:error, "Failed to connect to executor: #{inspect(reason)}"}
    end
  end

  def validate_code(code, language) do
    cond do
      String.length(code) > 10_000 ->
        {:error, "Code exceeds maximum length of 10KB"}

      language not in ["python", "javascript", "cpp", "java"] ->
        {:error, "Unsupported language: #{language}"}

      true ->
        :ok
    end
  end
end
