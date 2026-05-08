// src/context/AuthContext.js
// Provides global authentication state using React Context.
// Wraps the entire app so any component can access auth state.

import React, { createContext, useContext, useState, useEffect } from 'react';
import AuthService from '../services/authService';

// Create the context
const AuthContext = createContext(null);

/**
 * AuthProvider - wraps the app and provides auth state + actions to all children.
 */
export const AuthProvider = ({ children }) => {
  const [user, setUser] = useState(null);
  const [loading, setLoading] = useState(true);

  // On mount, restore user from localStorage (persists across page refreshes)
  useEffect(() => {
    const currentUser = AuthService.getCurrentUser();
    if (currentUser) {
      setUser(currentUser);
    }
    setLoading(false);
  }, []);

  /**
   * Login action — calls authService, updates state.
   */
  const login = async (username, password) => {
    const data = await AuthService.login(username, password);
    setUser({ username: data.username, role: data.role });
    return data;
  };

  /**
   * Logout action — calls authService, clears state.
   */
  const logout = async () => {
    await AuthService.logout();
    setUser(null);
  };

  /**
   * Check if current user is an admin.
   */
  const isAdmin = () => user && user.role === 'ROLE_ADMIN';

  const value = {
    user,
    login,
    logout,
    isAdmin,
    isAuthenticated: !!user,
    loading,
  };

  return (
    <AuthContext.Provider value={value}>
      {!loading && children}
    </AuthContext.Provider>
  );
};

/**
 * Custom hook to consume AuthContext.
 * Usage: const { user, login, logout, isAdmin } = useAuth();
 */
export const useAuth = () => {
  const context = useContext(AuthContext);
  if (!context) {
    throw new Error('useAuth must be used within an AuthProvider');
  }
  return context;
};

export default AuthContext;
