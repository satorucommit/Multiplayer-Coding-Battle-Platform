import { writable } from 'svelte/store';

export const currentRoute = writable('home');
export const username = writable('');
export const roomId = writable('');
export const darkMode = writable(false);
