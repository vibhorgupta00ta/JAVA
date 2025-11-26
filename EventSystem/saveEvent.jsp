<%@ page import="java.sql.*" %>
<%
    String name = request.getParameter("name");
    String date = request.getParameter("date");
    String location = request.getParameter("location");
    
    // Database connection
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection conn = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/event_system?useSSL=false&allowPublicKeyRetrieval=true", 
        "root", 
        "root"
    );
    PreparedStatement ps = conn.prepareStatement(
        "INSERT INTO events (name, date, location) VALUES (?, ?, ?)"
    );
    ps.setString(1, name);
    ps.setString(2, date);
    ps.setString(3, location);
    ps.executeUpdate();
    conn.close();
    
    response.sendRedirect("index.jsp");
%>