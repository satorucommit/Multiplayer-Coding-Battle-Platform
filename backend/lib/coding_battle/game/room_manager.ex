defmodule CodingBattle.Game.RoomManager do
  use GenServer
  alias CodingBattle.Game.Leaderboard

  # Client API

  def start_link(room_id) do
    GenServer.start_link(__MODULE__, room_id, name: via_tuple(room_id))
  end

  def join_room(room_id, username) do
    case get_or_create_room(room_id) do
      {:ok, _pid} ->
        GenServer.call(via_tuple(room_id), {:join, username})
      error ->
        error
    end
  end

  def leave_room(room_id, username) do
    GenServer.cast(via_tuple(room_id), {:leave, username})
  end

  def get_room_state(room_id) do
    GenServer.call(via_tuple(room_id), :get_state)
  end

  def update_score(room_id, username, time_taken) do
    GenServer.cast(via_tuple(room_id), {:update_score, username, time_taken})
  end

  def get_leaderboard(room_id) do
    GenServer.call(via_tuple(room_id), :get_leaderboard)
  end

  def start_game(room_id) do
    GenServer.call(via_tuple(room_id), :start_game)
  end

  # Server Callbacks

  @impl true
  def init(room_id) do
    state = %{
      room_id: room_id,
      players: %{},
      leaderboard: Leaderboard.new(),
      status: :waiting,
      current_problem: nil,
      start_time: nil
    }
    
    {:ok, state}
  end

  @impl true
  def handle_call({:join, username}, _from, state) do
    if Map.has_key?(state.players, username) do
      {:reply, {:error, "Username already taken"}, state}
    else
      player = %{
        username: username,
        joined_at: DateTime.utc_now(),
        score: 0
      }
      
      new_state = %{state | players: Map.put(state.players, username, player)}
      
      # Return serializable response
      response = %{
        room_id: new_state.room_id,
        players: new_state.players,
        status: new_state.status
      }
      
      {:reply, {:ok, response}, new_state}
    end
  end

  @impl true
  def handle_call(:get_state, _from, state) do
    # Return serializable state
    serializable_state = %{
      room_id: state.room_id,
      players: state.players,
      leaderboard: Leaderboard.get_rankings(state.leaderboard),
      status: state.status,
      current_problem: state.current_problem,
      start_time: state.start_time
    }
    {:reply, serializable_state, state}
  end

  @impl true
  def handle_call(:get_leaderboard, _from, state) do
    {:reply, Leaderboard.get_rankings(state.leaderboard), state}
  end

  @impl true
  def handle_call(:start_game, _from, state) do
    problem = get_random_problem()
    
    new_state = %{state | 
      status: :in_progress,
      current_problem: problem,
      start_time: DateTime.utc_now()
    }
    
    {:reply, {:ok, problem}, new_state}
  end

  @impl true
  def handle_cast({:leave, username}, state) do
    new_state = %{state | players: Map.delete(state.players, username)}
    {:noreply, new_state}
  end

  @impl true
  def handle_cast({:update_score, username, time_taken}, state) do
    score = calculate_score(time_taken, state.start_time)
    
    new_leaderboard = Leaderboard.update_score(state.leaderboard, username, score)
    new_state = %{state | leaderboard: new_leaderboard}
    
    {:noreply, new_state}
  end

  # Private Functions

  defp via_tuple(room_id) do
    {:via, Registry, {CodingBattle.Game.RoomRegistry, room_id}}
  end

  defp get_or_create_room(room_id) do
    case Registry.lookup(CodingBattle.Game.RoomRegistry, room_id) do
      [{pid, _}] ->
        {:ok, pid}
      [] ->
        CodingBattle.Game.RoomSupervisor.start_room(room_id)
    end
  end

  defp calculate_score(_time_taken, start_time) do
    base_score = 100
    
    seconds_elapsed = DateTime.diff(DateTime.utc_now(), start_time, :second)
    time_bonus = max(0, 60 - seconds_elapsed)
    
    base_score + time_bonus
  end

  defp get_random_problem do
    problems = [
      %{
        id: 1,
        title: "Two Sum",
        description: "Given an array of integers nums and an integer target, return indices of the two numbers that add up to target.",
        difficulty: "easy",
        test_cases: [
          %{input: "[2,7,11,15], 9", output: "[0,1]"},
          %{input: "[3,2,4], 6", output: "[1,2]"}
        ]
      },
      %{
        id: 2,
        title: "Reverse String",
        description: "Write a function that reverses a string.",
        difficulty: "easy",
        test_cases: [
          %{input: "hello", output: "olleh"},
          %{input: "world", output: "dlrow"}
        ]
      },
      %{
        id: 3,
        title: "Palindrome Check",
        description: "Check if a given string is a palindrome.",
        difficulty: "easy",
        test_cases: [
          %{input: "racecar", output: "true"},
          %{input: "hello", output: "false"}
        ]
      }
    ]
    
    Enum.random(problems)
  end
end
