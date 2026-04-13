<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*, util.DBConnection" %>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Students</title>
    <style>
        body { font-family: 'Segoe UI', Arial, sans-serif; background: #eef2f7; margin:0; padding:20px; }
        h2 { text-align:center; color:#333; }

        /* Tabs */
        .tabs { display:flex; justify-content:center; gap:20px; margin-bottom:30px; }
        .tab { padding:10px 20px; background:#fff; border-radius:8px; cursor:pointer; box-shadow:0 2px 5px rgba(0,0,0,0.1); transition:0.3s; }
        .tab.active { background:#007BFF; color:white; }

        /* Sections */
        .section { display:none; }
        .section.active { display:block; }

        /* Card */
        .card { background:#fff; padding:20px; border-radius:12px; box-shadow:0 3px 8px rgba(0,0,0,0.1); margin-bottom:20px; }

        input, select, textarea { width:100%; padding:10px; margin:8px 0; border-radius:6px; border:1px solid #ccc; }
        button { padding:10px 18px; border:none; border-radius:6px; cursor:pointer; transition:0.3s; }
        .btn-submit { background:#28a745; color:white; }
        .btn-submit:hover { background:#1e7e34; }
        .btn-cancel { background:#dc3545; color:white; }
        .btn-cancel:hover { background:#b21f2d; }

        table { width:100%; border-collapse:collapse; margin-top:15px; }
        th, td { border:1px solid #ddd; padding:8px; text-align:left; }
        th { background:#007BFF; color:white; }
        .edit-btn { background:#28a745; color:white; padding:5px 10px; border-radius:4px; }
        .delete-btn { background:#dc3545; color:white; padding:5px 10px; border-radius:4px; }

        /* Modal */
        .modal { display:none; position:fixed; top:0; left:0; width:100%; height:100%; background:rgba(0,0,0,0.5); justify-content:center; align-items:center; }
        .modal-content { background:#fff; padding:20px; border-radius:12px; width:500px; }
        .close { float:right; font-size:20px; cursor:pointer; }
    </style>
</head>
<body>

<h2>Manage Students</h2>

<!-- Tabs -->
<div class="tabs">
    <div class="tab active" onclick="showSection('add', this)">➕ Add Student</div>
    <div class="tab" onclick="showSection('edit', this)">✏️ Edit Student</div>
    <div class="tab" onclick="showSection('delete', this)">🗑️ Delete Student</div>
</div>

<!-- ADD STUDENT SECTION -->
<div id="add" class="section active card">
    <h3>Add New Student</h3>
    <form action="AddStudentServlet" method="post">
        <input type="text" name="id" placeholder="Student ID" required>
        <input type="text" name="name" placeholder="Full Name" required>
        <input type="password" name="password" placeholder="Password" required>
        <input type="text" name="role" value="student" required>
        <input type="text" name="scholar_no" placeholder="Scholar Number" required>
        <input type="text" name="contact_no" placeholder="Contact No" required>
        <input type="email" name="email" placeholder="Student Email" required>
        <input type="text" name="program" placeholder="Program" required>
        <input type="text" name="department" placeholder="Department" required>
        <input type="text" name="class" placeholder="Class" required>
        <input type="text" name="section" placeholder="Section">
        <input type="number" name="admission_year" placeholder="Admission Year" required>
        <textarea name="address" placeholder="Address"></textarea>
        <input type="text" name="father_name" placeholder="Father's Name">
        <input type="text" name="father_contact_no" placeholder="Father's Contact No">
        <input type="email" name="father_email" placeholder="Father's Email">
        <input type="text" name="mother_name" placeholder="Mother's Name">
        <input type="text" name="mother_contact_no" placeholder="Mother's Contact No">

        <div style="display:flex; justify-content:space-between; margin-top:15px;">
            <button type="button" class="btn-cancel" onclick="window.location.href='admindashboard.jsp'">Cancel</button>
            <button type="submit" class="btn-submit">Add Student</button>
        </div>
    </form>
</div>

<!-- EDIT STUDENT SECTION -->
<div id="edit" class="section card">
    <h3>Edit Students</h3>
    <table>
        <tr><th>ID</th><th>Name</th><th>Email</th><th>Action</th></tr>
        <%
            Connection conn = DBConnection.getConnection();
            Statement stmt = conn.createStatement();
            ResultSet rsEdit = stmt.executeQuery("SELECT * FROM students");
            while(rsEdit.next()) {
        %>
        <tr>
            <td><%= rsEdit.getString("id") %></td>
            <td><%= rsEdit.getString("name") %></td>
            <td><%= rsEdit.getString("email") %></td>
            <td>
                <button class="edit-btn" onclick="openEditModal(
                    '<%= rsEdit.getString("id") %>',
                    '<%= rsEdit.getString("name") %>',
                    '<%= rsEdit.getString("email") %>',
                    '<%= rsEdit.getString("contact_no") %>',
                    '<%= rsEdit.getString("address") %>'
                )">Edit</button>
            </td>
        </tr>
        <% } %>
    </table>
</div>

<!-- DELETE STUDENT SECTION -->
<div id="delete" class="section card">
    <h3>Delete Students</h3>
    <table>
        <tr><th>ID</th><th>Name</th><th>Email</th><th>Action</th></tr>
        <%
            Statement stmtDel = conn.createStatement();
            ResultSet rsDel = stmtDel.executeQuery("SELECT * FROM students");
            while(rsDel.next()) {
        %>
        <tr>
            <td><%= rsDel.getString("id") %></td>
            <td><%= rsDel.getString("name") %></td>
            <td><%= rsDel.getString("email") %></td>
            <td>
                <a href="DeleteStudentServlet?id=<%= rsDel.getString("id") %>" onclick="return confirm('Are you sure to delete this student?');">
                    <button class="delete-btn">Delete</button>
                </a>
            </td>
        </tr>
        <% } %>
    </table>
</div>

<!-- EDIT MODAL -->
<div id="editModal" class="modal">
    <div class="modal-content">
        <span class="close" onclick="closeEditModal()">&times;</span>
        <h3>Edit Student</h3>
        <form id="editForm" action="EditStudentServlet1" method="post">
            <input type="hidden" name="id" id="edit_id">

            <label>Full Name:</label>
            <input type="text" name="name" id="edit_name" placeholder="Full Name" required>

            <label>Email:</label>
            <input type="email" name="email" id="edit_email" placeholder="Email" required>

            <label>Contact No:</label>
            <input type="text" name="contact_no" id="edit_contact_no" placeholder="Contact No" required>

            <label>Address:</label>
            <textarea name="address" id="edit_address" placeholder="Address"></textarea>

            <div style="display:flex; justify-content:space-between; margin-top:15px;">
                <button type="button" class="btn-cancel" onclick="closeEditModal()">Cancel</button>
                <button type="submit" class="btn-submit">Update</button>
            </div>
        </form>
    </div>
</div>

<script>
    function showSection(sectionId, tabElement){
        const sections = document.querySelectorAll('.section');
        const tabs = document.querySelectorAll('.tab');
        sections.forEach(sec => sec.classList.remove('active'));
        tabs.forEach(tab => tab.classList.remove('active'));
        document.getElementById(sectionId).classList.add('active');
        tabElement.classList.add('active');
    }

    function openEditModal(id, name, email, contact, address){
        document.getElementById('edit_id').value = id;
        document.getElementById('edit_name').value = name;
        document.getElementById('edit_email').value = email;
        document.getElementById('edit_contact_no').value = contact;
        document.getElementById('edit_address').value = address;
        document.getElementById('editModal').style.display = 'flex';
    }

    function closeEditModal(){
        document.getElementById('editModal').style.display = 'none';
    }
</script>

</body>
</html>
