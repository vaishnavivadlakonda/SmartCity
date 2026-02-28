package com.Servlet;

import java.io.IOException;
import java.sql.Blob;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.Base64;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class ViewHistoryPlace
 */
@WebServlet("/ViewHistoryPlace")
public class ViewHistoryPlace extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ViewHistoryPlace() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
 // Database connection parameters
    private static final String JDBC_URL = "jdbc:mysql://localhost:3306/Smartcity-2025";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "root";
    @Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
String placeName = request.getParameter("placeName");  // Get the search query
        
        if (placeName == null || placeName.isEmpty()) {
            response.sendRedirect("ViewPlace.jsp?error=Please provide a place name.");
            return;
        }
        
        try {
            // Establish connection to the database
        	Class.forName("com.mysql.jdbc.Driver");
            Connection conn = DriverManager.getConnection(JDBC_URL, DB_USER, DB_PASSWORD);
            
            String sql = "SELECT name, location, description, photo FROM places WHERE name LIKE ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, "%" + placeName + "%"); // Search for places like the given name
            
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                // Fetch the place details and photo
                String name = rs.getString("name");
                String location = rs.getString("location");
                String description = rs.getString("description");
                Blob photoBlob = rs.getBlob("photo");
                
                // Convert BLOB to Base64 (if the photo exists)
                String photoBase64 = null;
                if (photoBlob != null) {
                    byte[] photoBytes = photoBlob.getBytes(1, (int) photoBlob.length());
                    photoBase64 = Base64.getEncoder().encodeToString(photoBytes);
                }
                
                // Set attributes to forward to JSP
                request.setAttribute("placeName", name);
                request.setAttribute("location", location);
                request.setAttribute("description", description);
                request.setAttribute("photo", photoBase64);
                
                // Forward the request to a JSP page to display results
                RequestDispatcher dispatcher = request.getRequestDispatcher("PlaceDetails.jsp");
                dispatcher.forward(request, response);
            } else {
                // If no matching place is found
                response.sendRedirect("ViewPlace.jsp?error=No place found with that name.");
            }
            
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("ViewPlace.jsp?error=An error occurred while searching.");
        }
    }

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
	}

}
