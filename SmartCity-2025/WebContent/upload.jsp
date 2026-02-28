<!DOCTYPE html>
<%@ page import="java.sql.Connection, java.sql.DriverManager, java.sql.PreparedStatement, java.sql.ResultSet" %>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Historical Places</title>
</head>
<body>
    <h1>Historical Places</h1>
    <a href="upload.jsp">Upload a New Place</a>
    <div>
        <% 
            // Connect to database and fetch data
            Connection conn = null;
            PreparedStatement stmt = null;
            ResultSet rs = null;
            try {
    			Class.forName("com.mysql.jdbc.Driver");
    			conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/Smartcity-2025","root", "root");
                stmt = conn.prepareStatement("SELECT * FROM places");
                rs = stmt.executeQuery();

                while (rs.next()) {
                    String name = rs.getString("name");
                    String location = rs.getString("location");
                    String description = rs.getString("description");
                    String photo = rs.getString("photo");
        %>
        <div>
            <h2><%= name %></h2>
            <p>Location: <%= location %></p>
            <p>About: <%= description %></p>
            <img src="images/<%= photo %>" alt="<%= name %>" width="400"/>
        </div>
        <% 
                }
            } catch (Exception e) {
                e.printStackTrace();
            } finally {
                if (rs != null) rs.close();
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            }
        %>
    </div>
</body>
</html>
