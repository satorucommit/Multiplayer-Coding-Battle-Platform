import { writable } from 'svelte/store';

export interface Player {
  username: string;
  score: number;
  rank?: number;
}

export interface Problem {
  id: number;
  title: string;
  description: string;
  difficulty: string;
  examples?: Array<{ input: string; output: string }>;
}

export interface ExecutionResult {
  output: string;
  error: string;
  execution_time: number;
  status: string;
}

export const players = writable<Player[]>([]);
export const currentProblem = writable<Problem | null>(null);
export const gameStatus = writable<'waiting' | 'in_progress' | 'finished'>('waiting');
export const lastResult = writable<ExecutionResult | null>(null);
export const chatMessages = writable<Array<{ username: string; message: string; timestamp: Date }>>([]);
