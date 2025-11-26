<%@ page import="java.util.*, app.Student, app.StudentDAO" %>
<%
    List<Student> students = StudentDAO.getAllStudents();
%>
<!DOCTYPE html>
<html>
<head>
    <title>Student List</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 30px; }
        table { border-collapse: collapse; width: 100%; }
        th, td { border: 1px solid #ccc; padding: 10px; text-align: left; }
        th { background-color: #f4f4f4; }
        a { display: inline-block; margin-top: 15px; padding: 8px 12px; background: #007bff; color: white; text-decoration: none; border-radius: 4px; }
        a:hover { background: #0056b3; }
    </style>
</head>
<body>
    <h1>🎓 Student Management System</h1>
    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Email</th>
            <th>Course</th>
        </tr>
        <% if (students.isEmpty()) { %>
        <tr>
            <td colspan="4" style="text-align: center; color: #888;">No students found. <a href="addStudent.jsp" style="color: #007bff;">Add one?</a></td>
        </tr>
        <% } else { 
            for (Student s : students) { %>
        <tr>
            <td><%= s.getId() %></td>
            <td><%= s.getName() %></td>
            <td><%= s.getEmail() %></td>
            <td><%= s.getCourse() %></td>
        </tr>
        <% } 
        } %>
    </table>
    <a href="addStudent.jsp">➕ Add New Student</a>
</body>
</html>