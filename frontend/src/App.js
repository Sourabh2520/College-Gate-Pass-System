// src/App.js
// Root component — sets up routing and wraps the app in AuthProvider.

import React from 'react';
import { BrowserRouter as Router, Routes, Route, Navigate } from 'react-router-dom';
import { ToastContainer } from 'react-toastify';
import 'react-toastify/dist/ReactToastify.css';

import { AuthProvider } from './context/AuthContext';
import ProtectedRoute from './components/ProtectedRoute';
import Navbar from './components/Navbar';

import LoginPage from './pages/LoginPage';
import DashboardPage from './pages/DashboardPage';
import StudentListPage from './pages/StudentListPage';
import StudentFormPage from './pages/StudentFormPage';

/**
 * Layout wrapper — adds the Navbar above content for authenticated pages.
 */
const AuthLayout = ({ children }) => (
  <>
    <Navbar />
    <main style={{ minHeight: 'calc(100vh - 60px)', background: '#f4f6fb' }}>
      {children}
    </main>
  </>
);

function App() {
  return (
    <Router>
      <AuthProvider>
        {/* Global toast notification container */}
        <ToastContainer
          position="top-right"
          autoClose={3000}
          hideProgressBar={false}
          newestOnTop
          closeOnClick
          pauseOnHover
          draggable
        />

        <Routes>
          {/* Public Route: Login */}
          <Route path="/login" element={<LoginPage />} />

          {/* Protected Routes: require authentication */}
          <Route
            path="/dashboard"
            element={
              <ProtectedRoute>
                <AuthLayout>
                  <DashboardPage />
                </AuthLayout>
              </ProtectedRoute>
            }
          />

          {/* View all students — ADMIN & USER */}
          <Route
            path="/students"
            element={
              <ProtectedRoute>
                <AuthLayout>
                  <StudentListPage />
                </AuthLayout>
              </ProtectedRoute>
            }
          />

          {/* Add new student — ADMIN only */}
          <Route
            path="/students/add"
            element={
              <ProtectedRoute adminOnly={true}>
                <AuthLayout>
                  <StudentFormPage />
                </AuthLayout>
              </ProtectedRoute>
            }
          />

          {/* Edit existing student — ADMIN only */}
          <Route
            path="/students/edit/:id"
            element={
              <ProtectedRoute adminOnly={true}>
                <AuthLayout>
                  <StudentFormPage />
                </AuthLayout>
              </ProtectedRoute>
            }
          />

          {/* Default redirect */}
          <Route path="/" element={<Navigate to="/dashboard" replace />} />

          {/* 404 fallback */}
          <Route
            path="*"
            element={
              <div style={{
                display: 'flex', flexDirection: 'column',
                alignItems: 'center', justifyContent: 'center',
                minHeight: '100vh', gap: '16px',
              }}>
                <div style={{ fontSize: '72px' }}>🔍</div>
                <h1>404 - Page Not Found</h1>
                <a href="/dashboard" style={{ color: '#1a73e8' }}>Go to Dashboard</a>
              </div>
            }
          />
        </Routes>
      </AuthProvider>
    </Router>
  );
}

export default App;
