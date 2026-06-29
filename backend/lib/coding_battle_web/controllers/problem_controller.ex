defmodule CodingBattleWeb.ProblemController do
  use CodingBattleWeb, :controller

  def index(conn, _params) do
    problems = [
      %{
        id: 1,
        title: "Two Sum",
        description: "Given an array of integers nums and an integer target, return indices of the two numbers that add up to target.",
        difficulty: "easy"
      },
      %{
        id: 2,
        title: "Reverse String",
        description: "Write a function that reverses a string.",
        difficulty: "easy"
      },
      %{
        id: 3,
        title: "Palindrome Check",
        description: "Check if a given string is a palindrome.",
        difficulty: "easy"
      }
    ]
    
    json(conn, %{problems: problems})
  end

  def show(conn, %{"id" => id}) do
    problem = %{
      id: String.to_integer(id),
      title: "Sample Problem",
      description: "Solve this problem",
      difficulty: "easy",
      test_cases: [
        %{input: "test", output: "expected"}
      ]
    }
    
    json(conn, %{problem: problem})
  end
end
