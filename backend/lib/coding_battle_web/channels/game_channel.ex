defmodule CodingBattleWeb.GameChannel do
  use CodingBattleWeb, :channel

  alias CodingBattle.Game.RoomManager
  alias CodingBattle.Execution.CodeRunner

  @impl true
  def join("room:" <> room_id, _payload, socket) do
    username = socket.assigns.username
    
    case RoomManager.join_room(room_id, username) do
      {:ok, room_state} ->
        send(self(), {:after_join, room_id})
        {:ok, %{room: room_state}, assign(socket, :room_id, room_id)}
      
      {:error, reason} ->
        {:error, %{reason: reason}}
    end
  end

  @impl true
  def handle_info({:after_join, room_id}, socket) do
    username = socket.assigns.username
    
    broadcast!(socket, "player_joined", %{
      username: username,
      timestamp: DateTime.utc_now()
    })
    
    push(socket, "room_state", RoomManager.get_room_state(room_id))
    {:noreply, socket}
  end

  @impl true
  def handle_in("submit_code", %{"code" => code, "language" => language, "problem_id" => problem_id}, socket) do
    room_id = socket.assigns.room_id
    username = socket.assigns.username
    
    # Execute code
    case CodeRunner.execute(code, language, problem_id) do
      {:ok, result} ->
        # Update score if correct
        if result.correct do
          time_taken = result.execution_time
          RoomManager.update_score(room_id, username, time_taken)
          
          # Broadcast leaderboard update
          leaderboard = RoomManager.get_leaderboard(room_id)
          broadcast!(socket, "leaderboard_update", %{leaderboard: leaderboard})
        end
        
        # Send result back to submitter
        push(socket, "execution_result", %{
          output: result.output,
          error: result.error,
          correct: result.correct,
          execution_time: result.execution_time,
          status: result.status
        })
        
        {:reply, {:ok, result}, socket}
      
      {:error, reason} ->
        {:reply, {:error, %{reason: reason}}, socket}
    end
  end

  @impl true
  def handle_in("chat_message", %{"message" => message}, socket) do
    username = socket.assigns.username
    
    broadcast!(socket, "chat_message", %{
      username: username,
      message: message,
      timestamp: DateTime.utc_now()
    })
    
    {:noreply, socket}
  end

  @impl true
  def handle_in("start_game", _payload, socket) do
    room_id = socket.assigns.room_id
    
    case RoomManager.start_game(room_id) do
      {:ok, problem} ->
        broadcast!(socket, "game_started", %{
          problem: problem,
          start_time: DateTime.utc_now()
        })
        
        {:reply, {:ok, %{problem: problem}}, socket}
      
      {:error, reason} ->
        {:reply, {:error, %{reason: reason}}, socket}
    end
  end

  @impl true
  def terminate(_reason, socket) do
    room_id = socket.assigns.room_id
    username = socket.assigns.username
    
    RoomManager.leave_room(room_id, username)
    
    broadcast!(socket, "player_left", %{
      username: username,
      timestamp: DateTime.utc_now()
    })
    
    :ok
  end
end
