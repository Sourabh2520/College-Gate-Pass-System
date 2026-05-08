// src/pages/StudentFormPage.js
// Reusable form for both Add (POST) and Edit (PUT) student operations.
// Detects mode based on whether an :id param is present in the URL.

import React, { useState, useEffect } from 'react';
import { useNavigate, useParams, Link } from 'react-router-dom';
import StudentService from '../services/studentService';
import { toast } from 'react-toastify';

const INITIAL_FORM = { name: '', email: '', course: '', mobile: '' };

const StudentFormPage = () => {
  const { id } = useParams();          // id present → Edit mode
  const isEdit = Boolean(id);
  const navigate = useNavigate();

  const [formData, setFormData] = useState(INITIAL_FORM);
  const [errors, setErrors] = useState({});
  const [loading, setLoading] = useState(false);
  const [fetchLoading, setFetchLoading] = useState(isEdit);

  // If editing, load existing student data
  useEffect(() => {
    if (isEdit) {
      const loadStudent = async () => {
        try {
          const student = await StudentService.getById(id);
          setFormData({
            name: student.name,
            email: student.email,
            course: student.course,
            mobile: student.mobile,
          });
        } catch {
          toast.error('Failed to load student data');
          navigate('/students');
        } finally {
          setFetchLoading(false);
        }
      };
      loadStudent();
    }
  }, [id, isEdit, navigate]);

  // ── Validation ──────────────────────────────────────────────────────────
  const validate = () => {
    const newErrors = {};

    if (!formData.name.trim()) {
      newErrors.name = 'Name is required';
    } else if (formData.name.trim().length < 2) {
      newErrors.name = 'Name must be at least 2 characters';
    }

    if (!formData.email.trim()) {
      newErrors.email = 'Email is required';
    } else if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(formData.email)) {
      newErrors.email = 'Please enter a valid email address';
    }

    if (!formData.course.trim()) {
      newErrors.course = 'Course is required';
    } else if (formData.course.trim().length < 2) {
      newErrors.course = 'Course must be at least 2 characters';
    }

    if (!formData.mobile.trim()) {
      newErrors.mobile = 'Mobile number is required';
    } else if (!/^[0-9]{10}$/.test(formData.mobile)) {
      newErrors.mobile = 'Mobile must be exactly 10 digits';
    }

    return newErrors;
  };

  const handleChange = (e) => {
    const { name, value } = e.target;
    setFormData((prev) => ({ ...prev, [name]: value }));
    if (errors[name]) setErrors((prev) => ({ ...prev, [name]: '' }));
  };

  // ── Submit ───────────────────────────────────────────────────────────────
  const handleSubmit = async (e) => {
    e.preventDefault();
    const validationErrors = validate();
    if (Object.keys(validationErrors).length > 0) {
      setErrors(validationErrors);
      return;
    }

    setLoading(true);
    try {
      if (isEdit) {
        await StudentService.update(id, formData);
        toast.success('Student updated successfully!');
      } else {
        await StudentService.create(formData);
        toast.success('Student created successfully!');
      }
      navigate('/students');
    } catch (err) {
      // Handle server-side validation errors
      const serverErrors = err.response?.data?.data;
      if (serverErrors && typeof serverErrors === 'object') {
        setErrors(serverErrors);
      } else {
        toast.error(err.response?.data?.message || 'An error occurred');
      }
    } finally {
      setLoading(false);
    }
  };

  if (fetchLoading) {
    return (
      <div style={styles.center}>
        <div style={styles.spinner} />
        <p>Loading student data...</p>
      </div>
    );
  }

  return (
    <div style={styles.page}>
      <div style={styles.card}>
        {/* Breadcrumb */}
        <div style={styles.breadcrumb}>
          <Link to="/students" style={styles.breadcrumbLink}>Students</Link>
          <span style={styles.breadcrumbSep}> / </span>
          <span>{isEdit ? 'Edit Student' : 'Add Student'}</span>
        </div>

        {/* Title */}
        <h1 style={styles.title}>
          {isEdit ? '✏️ Edit Student' : '➕ Add New Student'}
        </h1>
        <p style={styles.subtitle}>
          {isEdit
            ? 'Update the student information below.'
            : 'Fill in the details to register a new student.'}
        </p>

        {/* Form */}
        <form onSubmit={handleSubmit} style={styles.form} noValidate>
          <div style={styles.grid}>
            {/* Name */}
            <div style={styles.field}>
              <label style={styles.label}>Full Name *</label>
              <input
                type="text"
                name="name"
                value={formData.name}
                onChange={handleChange}
                placeholder="e.g. Aarav Sharma"
                style={{ ...styles.input, ...(errors.name ? styles.inputErr : {}) }}
              />
              {errors.name && <span style={styles.errText}>{errors.name}</span>}
            </div>

            {/* Email */}
            <div style={styles.field}>
              <label style={styles.label}>Email Address *</label>
              <input
                type="email"
                name="email"
                value={formData.email}
                onChange={handleChange}
                placeholder="e.g. aarav@example.com"
                style={{ ...styles.input, ...(errors.email ? styles.inputErr : {}) }}
              />
              {errors.email && <span style={styles.errText}>{errors.email}</span>}
            </div>

            {/* Course */}
            <div style={styles.field}>
              <label style={styles.label}>Course *</label>
              <input
                type="text"
                name="course"
                value={formData.course}
                onChange={handleChange}
                placeholder="e.g. B.Tech Computer Science"
                style={{ ...styles.input, ...(errors.course ? styles.inputErr : {}) }}
              />
              {errors.course && <span style={styles.errText}>{errors.course}</span>}
            </div>

            {/* Mobile */}
            <div style={styles.field}>
              <label style={styles.label}>Mobile Number *</label>
              <input
                type="tel"
                name="mobile"
                value={formData.mobile}
                onChange={handleChange}
                placeholder="10-digit number"
                maxLength={10}
                style={{ ...styles.input, ...(errors.mobile ? styles.inputErr : {}) }}
              />
              {errors.mobile && <span style={styles.errText}>{errors.mobile}</span>}
            </div>
          </div>

          {/* Buttons */}
          <div style={styles.btnRow}>
            <Link to="/students" style={styles.cancelBtn}>Cancel</Link>
            <button
              type="submit"
              disabled={loading}
              style={{ ...styles.submitBtn, ...(loading ? styles.btnDisabled : {}) }}
            >
              {loading
                ? (isEdit ? 'Updating...' : 'Adding...')
                : (isEdit ? '💾 Update Student' : '✅ Add Student')}
            </button>
          </div>
        </form>
      </div>
    </div>
  );
};

const styles = {
  page: {
    padding: '32px', maxWidth: '780px', margin: '0 auto',
  },
  card: {
    background: '#fff', borderRadius: '16px', padding: '36px',
    boxShadow: '0 2px 20px rgba(0,0,0,0.09)',
  },
  breadcrumb: { fontSize: '13px', color: '#888', marginBottom: '16px' },
  breadcrumbLink: { color: '#1a73e8', textDecoration: 'none', fontWeight: '500' },
  breadcrumbSep: { margin: '0 4px' },
  title: { margin: '0 0 6px', fontSize: '24px', fontWeight: '700', color: '#1a1a2e' },
  subtitle: { margin: '0 0 28px', color: '#666', fontSize: '14px' },
  form: {},
  grid: {
    display: 'grid', gridTemplateColumns: '1fr 1fr', gap: '20px',
    marginBottom: '28px',
  },
  field: { display: 'flex', flexDirection: 'column', gap: '6px' },
  label: { fontWeight: '600', fontSize: '14px', color: '#333' },
  input: {
    padding: '12px 14px', border: '1.5px solid #ddd',
    borderRadius: '8px', fontSize: '15px', outline: 'none', color: '#333',
    transition: 'border-color 0.2s',
  },
  inputErr: { borderColor: '#e53935' },
  errText: { color: '#e53935', fontSize: '12px' },
  btnRow: {
    display: 'flex', justifyContent: 'flex-end', gap: '12px', alignItems: 'center',
  },
  cancelBtn: {
    padding: '11px 24px', border: '1.5px solid #ddd',
    borderRadius: '8px', color: '#555', textDecoration: 'none',
    fontWeight: '600', fontSize: '14px', background: '#fff',
  },
  submitBtn: {
    padding: '11px 28px', background: 'linear-gradient(135deg, #1a73e8, #0d47a1)',
    color: '#fff', border: 'none', borderRadius: '8px',
    cursor: 'pointer', fontWeight: '600', fontSize: '15px',
  },
  btnDisabled: { opacity: 0.65, cursor: 'not-allowed' },
  center: {
    display: 'flex', flexDirection: 'column', alignItems: 'center',
    justifyContent: 'center', padding: '80px', gap: '16px',
  },
  spinner: {
    width: '40px', height: '40px', border: '4px solid #e0e0e0',
    borderTop: '4px solid #1a73e8', borderRadius: '50%',
    animation: 'spin 0.8s linear infinite',
  },
};

export default StudentFormPage;
