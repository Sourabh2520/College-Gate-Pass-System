// src/services/studentService.js
// Handles all student CRUD operations via the backend REST API.

import api from './api';

const StudentService = {
  /**
   * Fetch all students.
   * GET /api/students
   */
  getAll: async () => {
    const response = await api.get('/students');
    return response.data.data; // unwrap ApiResponse wrapper
  },

  /**
   * Fetch a single student by ID.
   * GET /api/students/:id
   */
  getById: async (id) => {
    const response = await api.get(`/students/${id}`);
    return response.data.data;
  },

  /**
   * Create a new student.
   * POST /api/students
   * @param {Object} student - { name, email, course, mobile }
   */
  create: async (student) => {
    const response = await api.post('/students', student);
    return response.data.data;
  },

  /**
   * Update an existing student.
   * PUT /api/students/:id
   * @param {number} id - Student ID
   * @param {Object} student - Updated student data
   */
  update: async (id, student) => {
    const response = await api.put(`/students/${id}`, student);
    return response.data.data;
  },

  /**
   * Delete a student by ID.
   * DELETE /api/students/:id
   */
  delete: async (id) => {
    const response = await api.delete(`/students/${id}`);
    return response.data;
  },
};

export default StudentService;
