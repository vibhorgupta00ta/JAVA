<%@ page import="java.sql.*" %>
<%
    int eventId = Integer.parseInt(request.getParameter("event_id"));
    String name = request.getParameter("name");
    String email = request.getParameter("email");
    
    // Database connection
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection conn = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/event_system?useSSL=false&allowPublicKeyRetrieval=true", 
        "root", 
        "root"
    );
    PreparedStatement ps = conn.prepareStatement(
        "INSERT INTO registrations (event_id, name, email) VALUES (?, ?, ?)"
    );
    ps.setInt(1, eventId);
    ps.setString(2, name);
    ps.setString(3, email);
    ps.executeUpdate();
    conn.close();
    
    response.sendRedirect("index.jsp");
%>