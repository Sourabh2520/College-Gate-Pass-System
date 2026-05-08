// src/pages/DashboardPage.js
// Main dashboard showing stats and quick actions.

import React, { useState, useEffect } from 'react';
import { Link } from 'react-router-dom';
import { useAuth } from '../context/AuthContext';
import StudentService from '../services/studentService';

const DashboardPage = () => {
  const { user, isAdmin } = useAuth();
  const [stats, setStats] = useState({ total: 0, loading: true });

  useEffect(() => {
    const fetchStats = async () => {
      try {
        const students = await StudentService.getAll();
        setStats({ total: students.length, loading: false });
      } catch {
        setStats({ total: 0, loading: false });
      }
    };
    fetchStats();
  }, []);

  const cards = [
    {
      icon: '👥',
      label: 'Total Students',
      value: stats.loading ? '...' : stats.total,
      color: '#1a73e8',
      bg: '#e8f0fe',
    },
    {
      icon: '📋',
      label: 'View All Students',
      value: 'Browse List',
      color: '#0f9d58',
      bg: '#e6f4ea',
      link: '/students',
    },
    ...(isAdmin()
      ? [
          {
            icon: '➕',
            label: 'Add New Student',
            value: 'Create Record',
            color: '#f4b400',
            bg: '#fef9e7',
            link: '/students/add',
          },
          {
            icon: '🛡',
            label: 'Your Role',
            value: 'Administrator',
            color: '#ea4335',
            bg: '#fce8e6',
          },
        ]
      : [
          {
            icon: '👤',
            label: 'Your Role',
            value: 'Viewer',
            color: '#9c27b0',
            bg: '#f3e5f5',
          },
        ]),
  ];

  return (
    <div style={styles.page}>
      {/* Welcome Banner */}
      <div style={styles.banner}>
        <div>
          <h1 style={styles.welcome}>Welcome back, {user?.username}! 👋</h1>
          <p style={styles.subtitle}>
            {isAdmin()
              ? 'You have full access to manage student records.'
              : 'You can view and browse student records.'}
          </p>
        </div>
        <div style={styles.roleChip}>
          {isAdmin() ? '🛡 ADMIN' : '👤 USER'}
        </div>
      </div>

      {/* Stats Cards */}
      <div style={styles.grid}>
        {cards.map((card, idx) => {
          const cardEl = (
            <div
              key={idx}
              style={{ ...styles.card, borderLeft: `4px solid ${card.color}` }}
            >
              <div style={{ ...styles.cardIcon, background: card.bg, color: card.color }}>
                {card.icon}
              </div>
              <div>
                <p style={styles.cardLabel}>{card.label}</p>
                <p style={{ ...styles.cardValue, color: card.color }}>{card.value}</p>
              </div>
            </div>
          );
          return card.link ? (
            <Link to={card.link} key={idx} style={{ textDecoration: 'none' }}>
              {cardEl}
            </Link>
          ) : (
            cardEl
          );
        })}
      </div>

      {/* Quick Actions */}
      <div style={styles.actions}>
        <h2 style={styles.actionsTitle}>Quick Actions</h2>
        <div style={styles.actionBtns}>
          <Link to="/students" style={styles.actionBtn}>
            📋 View Students
          </Link>
          {isAdmin() && (
            <Link to="/students/add" style={{ ...styles.actionBtn, background: '#0f9d58' }}>
              ➕ Add Student
            </Link>
          )}
        </div>
      </div>
    </div>
  );
};

const styles = {
  page: { padding: '32px', maxWidth: '1100px', margin: '0 auto' },
  banner: {
    background: 'linear-gradient(135deg, #1a73e8, #0d47a1)',
    borderRadius: '16px',
    padding: '28px 32px',
    marginBottom: '32px',
    display: 'flex',
    justifyContent: 'space-between',
    alignItems: 'center',
    color: '#fff',
  },
  welcome: { margin: '0 0 8px', fontSize: '26px', fontWeight: '700' },
  subtitle: { margin: 0, opacity: 0.85, fontSize: '15px' },
  roleChip: {
    background: 'rgba(255,255,255,0.2)',
    padding: '8px 20px',
    borderRadius: '20px',
    fontWeight: '700',
    fontSize: '15px',
  },
  grid: {
    display: 'grid',
    gridTemplateColumns: 'repeat(auto-fill, minmax(220px, 1fr))',
    gap: '20px',
    marginBottom: '32px',
  },
  card: {
    background: '#fff',
    borderRadius: '12px',
    padding: '20px',
    display: 'flex',
    alignItems: 'center',
    gap: '16px',
    boxShadow: '0 2px 12px rgba(0,0,0,0.08)',
    transition: 'transform 0.15s, box-shadow 0.15s',
    cursor: 'default',
  },
  cardIcon: {
    width: '48px',
    height: '48px',
    borderRadius: '12px',
    display: 'flex',
    alignItems: 'center',
    justifyContent: 'center',
    fontSize: '22px',
    flexShrink: 0,
  },
  cardLabel: { margin: '0 0 4px', fontSize: '13px', color: '#666', fontWeight: '500' },
  cardValue: { margin: 0, fontSize: '20px', fontWeight: '700' },
  actions: {
    background: '#fff',
    borderRadius: '12px',
    padding: '24px',
    boxShadow: '0 2px 12px rgba(0,0,0,0.08)',
  },
  actionsTitle: { margin: '0 0 16px', fontSize: '18px', color: '#333' },
  actionBtns: { display: 'flex', gap: '12px', flexWrap: 'wrap' },
  actionBtn: {
    background: '#1a73e8',
    color: '#fff',
    textDecoration: 'none',
    padding: '10px 22px',
    borderRadius: '8px',
    fontWeight: '600',
    fontSize: '14px',
    transition: 'opacity 0.2s',
  },
};

export default DashboardPage;
