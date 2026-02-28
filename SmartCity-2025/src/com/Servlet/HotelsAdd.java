package com.Servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class HotelsAdd
 */
@WebServlet("/HotelsAdd")
public class HotelsAdd extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Default constructor (no-argument constructor) implicitly provided by the servlet container.
    public HotelsAdd() {
        super();  // Optional, as it's implicitly called by the servlet container
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		 String name = request.getParameter("name");
	        String location = request.getParameter("location");
	        double rating = Double.parseDouble(request.getParameter("rating"));

	        // Database connection setup
	        String dbURL = "jdbc:mysql://localhost:3306/Smartcity-2025";
	        String dbUsername ="root"; // Your DB username
	        String dbPassword = "root"; // Your DB password
	        try {
				Class.forName("com.mysql.jdbc.Driver");
			} catch (ClassNotFoundException e1) {
				// TODO Auto-generated catch block
				e1.printStackTrace();
			}
	        // SQL Query to insert hotel
	        String insertSQL = "INSERT INTO hotels (name, location, rating) VALUES (?, ?, ?)";

	        try {
	            // Establish connection
	            Connection conn = DriverManager.getConnection(dbURL, dbUsername, dbPassword);

	            // Prepare statement
	            PreparedStatement statement = conn.prepareStatement(insertSQL);
	            statement.setString(1, name);
	            statement.setString(2, location);
	            statement.setDouble(3, rating);

	            // Execute update
	            int rowsInserted = statement.executeUpdate();
	            if (rowsInserted > 0) {
	                // Redirect or show success message
	                response.sendRedirect("HotelAddedsucess.jsp");
	            } else {
	                // Show error message
	                response.sendRedirect("error.jsp");
	            }
	        } catch (SQLException e) {
	            e.printStackTrace();
	            response.sendRedirect("error.jsp");
	        }
	    }
	}


