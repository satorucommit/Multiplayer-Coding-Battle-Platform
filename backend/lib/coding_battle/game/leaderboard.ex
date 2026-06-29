defmodule CodingBattle.Game.Leaderboard do
  @derive Jason.Encoder
  defstruct scores: %{}

  def new do
    %__MODULE__{}
  end

  def update_score(%__MODULE__{scores: scores} = leaderboard, username, points) do
    current_score = Map.get(scores, username, 0)
    new_scores = Map.put(scores, username, current_score + points)
    %{leaderboard | scores: new_scores}
  end

  def get_rankings(%__MODULE__{scores: scores}) do
    scores
    |> Enum.map(fn {username, score} -> %{username: username, score: score} end)
    |> Enum.sort_by(& &1.score, :desc)
  end

  def get_score(%__MODULE__{scores: scores}, username) do
    Map.get(scores, username, 0)
  end
end
