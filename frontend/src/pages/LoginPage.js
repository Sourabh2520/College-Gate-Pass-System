// src/pages/LoginPage.js
// Login form — authenticates user and redirects to dashboard on success.

import React, { useState } from 'react';
import { useNavigate, Navigate } from 'react-router-dom';
import { useAuth } from '../context/AuthContext';
import { toast } from 'react-toastify';

const LoginPage = () => {
  const { login, isAuthenticated } = useAuth();
  const navigate = useNavigate();

  const [formData, setFormData] = useState({ username: '', password: '' });
  const [errors, setErrors] = useState({});
  const [loading, setLoading] = useState(false);

  // Already logged in → redirect to dashboard
  if (isAuthenticated) {
    return <Navigate to="/dashboard" replace />;
  }

  // ── Validate form fields ─────────────────────────────────────────────────
  const validate = () => {
    const newErrors = {};
    if (!formData.username.trim()) newErrors.username = 'Username is required';
    if (!formData.password.trim()) newErrors.password = 'Password is required';
    else if (formData.password.length < 4) newErrors.password = 'Password too short';
    return newErrors;
  };

  const handleChange = (e) => {
    const { name, value } = e.target;
    setFormData((prev) => ({ ...prev, [name]: value }));
    // Clear error as user types
    if (errors[name]) setErrors((prev) => ({ ...prev, [name]: '' }));
  };

  // ── Handle form submit ───────────────────────────────────────────────────
  const handleSubmit = async (e) => {
    e.preventDefault();
    const validationErrors = validate();
    if (Object.keys(validationErrors).length > 0) {
      setErrors(validationErrors);
      return;
    }

    setLoading(true);
    try {
      await login(formData.username, formData.password);
      toast.success(`Welcome back, ${formData.username}!`);
      navigate('/dashboard');
    } catch (err) {
      const msg =
        err.response?.data?.message || 'Invalid username or password';
      toast.error(msg);
      setErrors({ general: msg });
    } finally {
      setLoading(false);
    }
  };

  return (
    <div style={styles.page}>
      <div style={styles.card}>
        {/* Header */}
        <div style={styles.header}>
          <div style={styles.icon}>🎓</div>
          <h1 style={styles.title}>Student Management</h1>
          <p style={styles.subtitle}>Sign in to your account</p>
        </div>

        {/* General error */}
        {errors.general && (
          <div style={styles.errorAlert}>{errors.general}</div>
        )}

        {/* Login Form */}
        <form onSubmit={handleSubmit} style={styles.form} noValidate>
          <div style={styles.field}>
            <label style={styles.label}>Username</label>
            <input
              type="text"
              name="username"
              value={formData.username}
              onChange={handleChange}
              placeholder="Enter your username"
              style={{
                ...styles.input,
                ...(errors.username ? styles.inputError : {}),
              }}
              autoComplete="username"
            />
            {errors.username && (
              <span style={styles.fieldError}>{errors.username}</span>
            )}
          </div>

          <div style={styles.field}>
            <label style={styles.label}>Password</label>
            <input
              type="password"
              name="password"
              value={formData.password}
              onChange={handleChange}
              placeholder="Enter your password"
              style={{
                ...styles.input,
                ...(errors.password ? styles.inputError : {}),
              }}
              autoComplete="current-password"
            />
            {errors.password && (
              <span style={styles.fieldError}>{errors.password}</span>
            )}
          </div>

          <button
            type="submit"
            disabled={loading}
            style={{ ...styles.button, ...(loading ? styles.buttonDisabled : {}) }}
          >
            {loading ? 'Signing in...' : 'Sign In'}
          </button>
        </form>

        {/* Default credentials hint */}
        <div style={styles.hint}>
          <p style={styles.hintTitle}>Default Credentials</p>
          <p style={styles.hintText}>
            <strong>Admin:</strong> admin / admin123 &nbsp;|&nbsp;
            <strong>User:</strong> user / user123
          </p>
        </div>
      </div>
    </div>
  );
};

const styles = {
  page: {
    minHeight: '100vh',
    background: 'linear-gradient(135deg, #1a73e8 0%, #0d47a1 100%)',
    display: 'flex',
    alignItems: 'center',
    justifyContent: 'center',
    padding: '20px',
  },
  card: {
    background: '#fff',
    borderRadius: '16px',
    padding: '40px',
    width: '100%',
    maxWidth: '420px',
    boxShadow: '0 20px 60px rgba(0,0,0,0.15)',
  },
  header: { textAlign: 'center', marginBottom: '28px' },
  icon: { fontSize: '48px', marginBottom: '12px' },
  title: { margin: '0 0 6px', fontSize: '26px', fontWeight: '700', color: '#1a1a2e' },
  subtitle: { margin: 0, color: '#666', fontSize: '15px' },
  errorAlert: {
    background: '#ffebee',
    color: '#c62828',
    border: '1px solid #ef9a9a',
    borderRadius: '8px',
    padding: '12px',
    marginBottom: '16px',
    fontSize: '14px',
    textAlign: 'center',
  },
  form: { display: 'flex', flexDirection: 'column', gap: '18px' },
  field: { display: 'flex', flexDirection: 'column', gap: '6px' },
  label: { fontWeight: '600', fontSize: '14px', color: '#333' },
  input: {
    padding: '12px 14px',
    border: '1.5px solid #ddd',
    borderRadius: '8px',
    fontSize: '15px',
    outline: 'none',
    transition: 'border-color 0.2s',
    color: '#333',
  },
  inputError: { borderColor: '#e53935' },
  fieldError: { color: '#e53935', fontSize: '12px' },
  button: {
    background: 'linear-gradient(135deg, #1a73e8, #0d47a1)',
    color: '#fff',
    border: 'none',
    borderRadius: '8px',
    padding: '14px',
    fontSize: '16px',
    fontWeight: '600',
    cursor: 'pointer',
    marginTop: '6px',
    transition: 'opacity 0.2s',
  },
  buttonDisabled: { opacity: 0.6, cursor: 'not-allowed' },
  hint: {
    marginTop: '24px',
    background: '#f0f4ff',
    borderRadius: '8px',
    padding: '12px 16px',
    textAlign: 'center',
  },
  hintTitle: { margin: '0 0 4px', fontWeight: '700', color: '#1a73e8', fontSize: '13px' },
  hintText: { margin: 0, fontSize: '13px', color: '#555' },
};

export default LoginPage;
