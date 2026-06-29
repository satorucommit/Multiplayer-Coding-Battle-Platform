import axios from 'axios';

const API_BASE_URL = 'http://localhost:4000/api';

const api = axios.create({
  baseURL: API_BASE_URL,
  headers: {
    'Content-Type': 'application/json'
  }
});

export const roomApi = {
  createRoom: async (roomName: string, creator: string) => {
    const response = await api.post('/rooms', { room_name: roomName, creator });
    return response.data;
  },

  listRooms: async () => {
    const response = await api.get('/rooms');
    return response.data;
  },

  getRoom: async (roomId: string) => {
    const response = await api.get(`/rooms/${roomId}`);
    return response.data;
  }
};

export const problemApi = {
  listProblems: async () => {
    const response = await api.get('/problems');
    return response.data;
  },

  getProblem: async (problemId: string) => {
    const response = await api.get(`/problems/${problemId}`);
    return response.data;
  }
};

export const executionApi = {
  executeCode: async (code: string, language: string) => {
    const response = await api.post('/execute', { code, language });
    return response.data;
  }
};

export const leaderboardApi = {
  getLeaderboard: async (roomId: string) => {
    const response = await api.get(`/leaderboard/${roomId}`);
    return response.data;
  }
};

export default api;
