// src/components/Navbar.js
// Top navigation bar shown on all authenticated pages.

import React from 'react';
import { Link, useNavigate } from 'react-router-dom';
import { useAuth } from '../context/AuthContext';
import { toast } from 'react-toastify';

const Navbar = () => {
  const { user, logout, isAdmin } = useAuth();
  const navigate = useNavigate();

  const handleLogout = async () => {
    await logout();
    toast.success('Logged out successfully!');
    navigate('/login');
  };

  return (
    <nav style={styles.nav}>
      <div style={styles.brand}>
        <span style={styles.brandIcon}>🎓</span>
        <Link to="/dashboard" style={styles.brandText}>
          Student MS
        </Link>
      </div>

      <div style={styles.links}>
        <Link to="/dashboard" style={styles.link}>Dashboard</Link>
        <Link to="/students" style={styles.link}>Students</Link>
        {isAdmin() && (
          <Link to="/students/add" style={styles.link}>Add Student</Link>
        )}
      </div>

      <div style={styles.userSection}>
        <span style={styles.userBadge}>
          {isAdmin() ? '🛡 Admin' : '👤 User'}
        </span>
        <span style={styles.username}>{user?.username}</span>
        <button onClick={handleLogout} style={styles.logoutBtn}>
          Logout
        </button>
      </div>
    </nav>
  );
};

const styles = {
  nav: {
    display: 'flex',
    alignItems: 'center',
    justifyContent: 'space-between',
    backgroundColor: '#1a73e8',
    padding: '0 24px',
    height: '60px',
    boxShadow: '0 2px 6px rgba(0,0,0,0.2)',
    position: 'sticky',
    top: 0,
    zIndex: 1000,
  },
  brand: {
    display: 'flex',
    alignItems: 'center',
    gap: '8px',
  },
  brandIcon: { fontSize: '22px' },
  brandText: {
    color: '#fff',
    textDecoration: 'none',
    fontSize: '20px',
    fontWeight: '700',
    letterSpacing: '0.5px',
  },
  links: {
    display: 'flex',
    gap: '24px',
  },
  link: {
    color: 'rgba(255,255,255,0.85)',
    textDecoration: 'none',
    fontSize: '15px',
    fontWeight: '500',
    padding: '6px 0',
    borderBottom: '2px solid transparent',
    transition: 'all 0.2s',
  },
  userSection: {
    display: 'flex',
    alignItems: 'center',
    gap: '12px',
  },
  userBadge: {
    backgroundColor: 'rgba(255,255,255,0.2)',
    color: '#fff',
    padding: '3px 10px',
    borderRadius: '12px',
    fontSize: '13px',
    fontWeight: '600',
  },
  username: {
    color: '#fff',
    fontSize: '14px',
    fontWeight: '500',
  },
  logoutBtn: {
    backgroundColor: 'rgba(255,255,255,0.15)',
    color: '#fff',
    border: '1px solid rgba(255,255,255,0.4)',
    padding: '6px 16px',
    borderRadius: '6px',
    cursor: 'pointer',
    fontSize: '14px',
    fontWeight: '500',
    transition: 'background 0.2s',
  },
};

export default Navbar;
