import { Socket } from 'phoenix';

export class GameSocket {
  private socket: Socket | null = null;
  private channel: any = null;

  connect(username: string) {
    this.socket = new Socket('ws://localhost:4000/socket', {
      params: { username }
    });

    this.socket.connect();
    return this.socket;
  }

  joinRoom(roomId: string, callbacks: {
    onJoined?: (response: any) => void;
    onPlayerJoined?: (payload: any) => void;
    onPlayerLeft?: (payload: any) => void;
    onLeaderboardUpdate?: (payload: any) => void;
    onExecutionResult?: (payload: any) => void;
    onGameStarted?: (payload: any) => void;
    onChatMessage?: (payload: any) => void;
  }) {
    if (!this.socket) {
      throw new Error('Socket not connected');
    }

    this.channel = this.socket.channel(`room:${roomId}`, {});

    // Set up event listeners
    if (callbacks.onPlayerJoined) {
      this.channel.on('player_joined', callbacks.onPlayerJoined);
    }
    
    if (callbacks.onPlayerLeft) {
      this.channel.on('player_left', callbacks.onPlayerLeft);
    }
    
    if (callbacks.onLeaderboardUpdate) {
      this.channel.on('leaderboard_update', callbacks.onLeaderboardUpdate);
    }
    
    if (callbacks.onExecutionResult) {
      this.channel.on('execution_result', callbacks.onExecutionResult);
    }
    
    if (callbacks.onGameStarted) {
      this.channel.on('game_started', callbacks.onGameStarted);
    }
    
    if (callbacks.onChatMessage) {
      this.channel.on('chat_message', callbacks.onChatMessage);
    }

    // Join the channel
    this.channel
      .join()
      .receive('ok', (resp: any) => {
        console.log('Joined successfully', resp);
        if (callbacks.onJoined) {
          callbacks.onJoined(resp);
        }
      })
      .receive('error', (resp: any) => {
        console.error('Unable to join', resp);
      });

    return this.channel;
  }

  submitCode(code: string, language: string, problemId: number) {
    if (!this.channel) {
      throw new Error('Not connected to a room');
    }

    return new Promise((resolve, reject) => {
      this.channel
        .push('submit_code', { code, language, problem_id: problemId })
        .receive('ok', resolve)
        .receive('error', reject);
    });
  }

  sendChatMessage(message: string) {
    if (!this.channel) {
      throw new Error('Not connected to a room');
    }

    this.channel.push('chat_message', { message });
  }

  startGame() {
    if (!this.channel) {
      throw new Error('Not connected to a room');
    }

    return new Promise((resolve, reject) => {
      this.channel
        .push('start_game', {})
        .receive('ok', resolve)
        .receive('error', reject);
    });
  }

  disconnect() {
    if (this.channel) {
      this.channel.leave();
    }
    
    if (this.socket) {
      this.socket.disconnect();
    }
  }
}
