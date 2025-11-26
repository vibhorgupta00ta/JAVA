<%@ page import="java.sql.*" %>
<html>
<head>
    <title>Event System</title>
    <style>
        body { font-family: Arial; margin: 40px; }
        table { border-collapse: collapse; width: 100%; }
        th, td { border: 1px solid black; padding: 10px; text-align: left; }
        th { background-color: #4CAF50; color: white; }
        a { color: blue; text-decoration: none; }
        a:hover { text-decoration: underline; }
    </style>
</head>
<body>
    <h1>Event Registration System</h1>
    
    <h2>All Events</h2>
    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Date</th>
            <th>Location</th>
            <th>Action</th>
        </tr>
        <%
            Connection conn = DBConnection.getConnection();
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery("SELECT * FROM events");
            
            while(rs.next()) {
        %>
        <tr>
            <td><%= rs.getInt("id") %></td>
            <td><%= rs.getString("name") %></td>
            <td><%= rs.getDate("date") %></td>
            <td><%= rs.getString("location") %></td>
            <td><a href="register.jsp?id=<%= rs.getInt("id") %>">Register</a></td>
        </tr>
        <%
            }
            conn.close();
        %>
    </table>
    
    <br><br>
    <a href="addEvent.jsp"><button>Add New Event</button></a>
    <a href="viewRegistrations.jsp"><button>View All Registrations</button></a>
</body>
</html>