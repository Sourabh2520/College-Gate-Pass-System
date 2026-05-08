// src/services/authService.js
// Handles all authentication-related API calls (login, logout).

import api from './api';

const AuthService = {
  /**
   * Login with username and password.
   * On success, stores JWT token and user info in localStorage.
   * Returns the JwtResponse data from the backend.
   */
  login: async (username, password) => {
    const response = await api.post('/auth/login', { username, password });
    const { data } = response.data; // ApiResponse wrapper → data field

    if (data && data.token) {
      // Store token and user info for subsequent requests
      localStorage.setItem('token', data.token);
      localStorage.setItem('user', JSON.stringify({
        username: data.username,
        role: data.role,
      }));
    }
    return data;
  },

  /**
   * Logout — calls backend and clears local storage.
   */
  logout: async () => {
    try {
      await api.post('/auth/logout');
    } catch (err) {
      // Even if server call fails, clear local data
    } finally {
      localStorage.removeItem('token');
      localStorage.removeItem('user');
    }
  },

  /**
   * Get the currently logged-in user from localStorage.
   * Returns null if not logged in.
   */
  getCurrentUser: () => {
    const user = localStorage.getItem('user');
    return user ? JSON.parse(user) : null;
  },

  /**
   * Check if any user is currently authenticated.
   */
  isAuthenticated: () => {
    return !!localStorage.getItem('token');
  },

  /**
   * Check if current user has ADMIN role.
   */
  isAdmin: () => {
    const user = AuthService.getCurrentUser();
    return user && user.role === 'ROLE_ADMIN';
  },
};

export default AuthService;
