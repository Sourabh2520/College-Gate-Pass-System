// src/pages/StudentListPage.js
// Displays all students in a table with edit/delete actions.

import React, { useState, useEffect, useCallback } from 'react';
import { Link, useNavigate } from 'react-router-dom';
import { useAuth } from '../context/AuthContext';
import StudentService from '../services/studentService';
import { toast } from 'react-toastify';

const StudentListPage = () => {
  const { isAdmin } = useAuth();
  const navigate = useNavigate();

  const [students, setStudents] = useState([]);
  const [loading, setLoading] = useState(true);
  const [searchTerm, setSearchTerm] = useState('');
  const [deleteConfirm, setDeleteConfirm] = useState(null); // ID to delete

  // Fetch all students on mount
  const fetchStudents = useCallback(async () => {
    setLoading(true);
    try {
      const data = await StudentService.getAll();
      setStudents(data || []);
    } catch (err) {
      toast.error('Failed to load students');
    } finally {
      setLoading(false);
    }
  }, []);

  useEffect(() => {
    fetchStudents();
  }, [fetchStudents]);

  // Handle delete with confirmation
  const handleDelete = async (id) => {
    try {
      await StudentService.delete(id);
      toast.success('Student deleted successfully!');
      setDeleteConfirm(null);
      fetchStudents();
    } catch (err) {
      toast.error(err.response?.data?.message || 'Failed to delete student');
      setDeleteConfirm(null);
    }
  };

  // Filter students by search term
  const filtered = students.filter(
    (s) =>
      s.name.toLowerCase().includes(searchTerm.toLowerCase()) ||
      s.email.toLowerCase().includes(searchTerm.toLowerCase()) ||
      s.course.toLowerCase().includes(searchTerm.toLowerCase()) ||
      s.mobile.includes(searchTerm)
  );

  return (
    <div style={styles.page}>
      {/* Header */}
      <div style={styles.header}>
        <div>
          <h1 style={styles.title}>Students</h1>
          <p style={styles.subtitle}>{students.length} student(s) enrolled</p>
        </div>
        {isAdmin() && (
          <Link to="/students/add" style={styles.addBtn}>
            ➕ Add Student
          </Link>
        )}
      </div>

      {/* Search Bar */}
      <div style={styles.searchBar}>
        <input
          type="text"
          placeholder="🔍  Search by name, email, course or mobile..."
          value={searchTerm}
          onChange={(e) => setSearchTerm(e.target.value)}
          style={styles.searchInput}
        />
        {searchTerm && (
          <button onClick={() => setSearchTerm('')} style={styles.clearBtn}>✕</button>
        )}
      </div>

      {/* Table */}
      {loading ? (
        <div style={styles.center}>
          <div style={styles.spinner} />
          <p>Loading students...</p>
        </div>
      ) : filtered.length === 0 ? (
        <div style={styles.empty}>
          <div style={{ fontSize: '48px' }}>📭</div>
          <p style={{ fontSize: '18px', color: '#666' }}>
            {searchTerm ? 'No students match your search.' : 'No students found.'}
          </p>
          {isAdmin() && !searchTerm && (
            <Link to="/students/add" style={styles.addBtn}>Add First Student</Link>
          )}
        </div>
      ) : (
        <div style={styles.tableWrap}>
          <table style={styles.table}>
            <thead>
              <tr style={styles.thead}>
                <th style={styles.th}>#</th>
                <th style={styles.th}>Name</th>
                <th style={styles.th}>Email</th>
                <th style={styles.th}>Course</th>
                <th style={styles.th}>Mobile</th>
                {isAdmin() && <th style={styles.th}>Actions</th>}
              </tr>
            </thead>
            <tbody>
              {filtered.map((student, idx) => (
                <tr
                  key={student.id}
                  style={idx % 2 === 0 ? styles.trEven : styles.trOdd}
                >
                  <td style={styles.td}>{student.id}</td>
                  <td style={styles.td}>
                    <div style={styles.nameCell}>
                      <div style={styles.avatar}>
                        {student.name.charAt(0).toUpperCase()}
                      </div>
                      {student.name}
                    </div>
                  </td>
                  <td style={styles.td}>{student.email}</td>
                  <td style={styles.td}>
                    <span style={styles.courseBadge}>{student.course}</span>
                  </td>
                  <td style={styles.td}>{student.mobile}</td>
                  {isAdmin() && (
                    <td style={styles.td}>
                      <div style={styles.actionBtns}>
                        <button
                          onClick={() => navigate(`/students/edit/${student.id}`)}
                          style={styles.editBtn}
                        >
                          ✏ Edit
                        </button>
                        <button
                          onClick={() => setDeleteConfirm(student.id)}
                          style={styles.deleteBtn}
                        >
                          🗑 Delete
                        </button>
                      </div>
                    </td>
                  )}
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      )}

      {/* Delete Confirmation Modal */}
      {deleteConfirm && (
        <div style={styles.modalOverlay}>
          <div style={styles.modal}>
            <div style={{ fontSize: '40px', marginBottom: '16px' }}>⚠️</div>
            <h2 style={styles.modalTitle}>Confirm Delete</h2>
            <p style={styles.modalText}>
              Are you sure you want to delete this student? This action cannot be undone.
            </p>
            <div style={styles.modalBtns}>
              <button
                onClick={() => setDeleteConfirm(null)}
                style={styles.cancelBtn}
              >
                Cancel
              </button>
              <button
                onClick={() => handleDelete(deleteConfirm)}
                style={styles.confirmDeleteBtn}
              >
                Yes, Delete
              </button>
            </div>
          </div>
        </div>
      )}
    </div>
  );
};

const styles = {
  page: { padding: '32px', maxWidth: '1100px', margin: '0 auto' },
  header: {
    display: 'flex', justifyContent: 'space-between', alignItems: 'center',
    marginBottom: '24px',
  },
  title: { margin: '0 0 4px', fontSize: '26px', fontWeight: '700', color: '#1a1a2e' },
  subtitle: { margin: 0, color: '#666', fontSize: '14px' },
  addBtn: {
    background: '#1a73e8', color: '#fff', textDecoration: 'none',
    padding: '10px 22px', borderRadius: '8px', fontWeight: '600', fontSize: '14px',
  },
  searchBar: {
    display: 'flex', alignItems: 'center', gap: '8px',
    marginBottom: '20px', position: 'relative',
  },
  searchInput: {
    flex: 1, padding: '12px 16px', border: '1.5px solid #ddd',
    borderRadius: '8px', fontSize: '15px', outline: 'none',
  },
  clearBtn: {
    background: '#eee', border: 'none', padding: '8px 12px',
    borderRadius: '6px', cursor: 'pointer', fontSize: '14px',
  },
  center: {
    textAlign: 'center', padding: '60px',
    display: 'flex', flexDirection: 'column', alignItems: 'center', gap: '16px',
  },
  spinner: {
    width: '40px', height: '40px', border: '4px solid #e0e0e0',
    borderTop: '4px solid #1a73e8', borderRadius: '50%',
    animation: 'spin 0.8s linear infinite',
  },
  empty: {
    textAlign: 'center', padding: '60px',
    background: '#fff', borderRadius: '12px',
    boxShadow: '0 2px 12px rgba(0,0,0,0.07)',
  },
  tableWrap: {
    background: '#fff', borderRadius: '12px',
    boxShadow: '0 2px 12px rgba(0,0,0,0.08)', overflow: 'hidden',
  },
  table: { width: '100%', borderCollapse: 'collapse' },
  thead: { background: '#1a73e8' },
  th: {
    padding: '14px 16px', textAlign: 'left', color: '#fff',
    fontWeight: '600', fontSize: '14px',
  },
  trEven: { background: '#fff' },
  trOdd: { background: '#f8f9ff' },
  td: { padding: '14px 16px', fontSize: '14px', color: '#333', borderBottom: '1px solid #eee' },
  nameCell: { display: 'flex', alignItems: 'center', gap: '10px' },
  avatar: {
    width: '32px', height: '32px', borderRadius: '50%',
    background: '#1a73e8', color: '#fff', display: 'flex',
    alignItems: 'center', justifyContent: 'center',
    fontWeight: '700', fontSize: '14px', flexShrink: 0,
  },
  courseBadge: {
    background: '#e8f0fe', color: '#1a73e8', padding: '4px 10px',
    borderRadius: '12px', fontSize: '13px', fontWeight: '500',
  },
  actionBtns: { display: 'flex', gap: '8px' },
  editBtn: {
    background: '#fff3e0', color: '#f57c00', border: '1px solid #f57c00',
    padding: '5px 12px', borderRadius: '6px', cursor: 'pointer', fontSize: '13px',
  },
  deleteBtn: {
    background: '#ffebee', color: '#c62828', border: '1px solid #c62828',
    padding: '5px 12px', borderRadius: '6px', cursor: 'pointer', fontSize: '13px',
  },
  modalOverlay: {
    position: 'fixed', top: 0, left: 0, right: 0, bottom: 0,
    background: 'rgba(0,0,0,0.5)', display: 'flex',
    alignItems: 'center', justifyContent: 'center', zIndex: 9999,
  },
  modal: {
    background: '#fff', borderRadius: '16px', padding: '40px',
    maxWidth: '400px', width: '90%', textAlign: 'center',
    boxShadow: '0 20px 60px rgba(0,0,0,0.2)',
  },
  modalTitle: { margin: '0 0 12px', fontSize: '22px', color: '#1a1a2e' },
  modalText: { margin: '0 0 24px', color: '#666', fontSize: '15px' },
  modalBtns: { display: 'flex', gap: '12px', justifyContent: 'center' },
  cancelBtn: {
    padding: '10px 24px', border: '1.5px solid #ddd', background: '#fff',
    borderRadius: '8px', cursor: 'pointer', fontSize: '14px', fontWeight: '600',
  },
  confirmDeleteBtn: {
    padding: '10px 24px', border: 'none', background: '#e53935',
    color: '#fff', borderRadius: '8px', cursor: 'pointer', fontSize: '14px', fontWeight: '600',
  },
};

export default StudentListPage;
