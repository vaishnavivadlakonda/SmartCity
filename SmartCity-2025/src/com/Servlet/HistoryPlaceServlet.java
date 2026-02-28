package com.Servlet;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Paths;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

/**
 * Servlet implementation class HistoryPlaceServlet
 */
@WebServlet("/HistoryPlaceServlet")
@MultipartConfig(maxFileSize = 1024 * 1024 * 5) // 5 MB limit
public class HistoryPlaceServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public HistoryPlaceServlet() {
        super();
        // TODO Auto-generated constructor stub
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
	        // Get form data
	        String name = request.getParameter("name");
	        String location = request.getParameter("location");
	        String description = request.getParameter("description");

	        // Get the uploaded file part
	        Part filePart = request.getPart("photo");  // "photo" is the name attribute in the form
	        if (filePart == null) {
	            response.sendRedirect("Upload1.jsp?error=File upload failed. Please try again.");
	            return;
	        }

	        // Get the file name from the Part object
	        String fileName = getFileName(filePart);
	        if (fileName == null || fileName.isEmpty()) {
	            response.sendRedirect("Upload1.jsp?error=Invalid file name.");
	            return;
	        }

	        // Define the upload path
	        String uploadPath = "D:\\Majorproject2024\\Miniproject2025\\SmartCity-2025\\WebContent\\place1\\" + fileName;
	        File uploadDir = new File("D:\\Majorproject2024\\Miniproject2025\\SmartCity-2025\\WebContent\\place1");

	        // Create directory if it doesn't exist
	        if (!uploadDir.exists()) {
	            uploadDir.mkdirs();  // Create the directory
	        }
	     // Debugging statements
	        System.out.println("File Name: " + fileName);
	        System.out.println("Upload Path: " + uploadPath);
	        // Get the InputStream of the uploaded file
	        InputStream inputStream = filePart.getInputStream();

	        // Save the uploaded file to the disk
	     // Save the uploaded file
	        try {
	            filePart.write(uploadPath);

	            // Now store the place details in the database
	            String jdbcURL = "jdbc:mysql://localhost:3306/Smartcity-2025";
	            String dbUser = "root"; 
	            String dbPassword = "root"; 

	            String sql = "INSERT INTO places values(?, ?, ?, ? )";

	            // Establish a connection to the database
	            
			    
        		
    			Class.forName("com.mysql.jdbc.Driver");
    			Connection con1=DriverManager.getConnection(jdbcURL, dbUser, dbPassword);
    		/*Connection con1=DriverManager.getConnection(jdbcURL, dbUser, dbPassword);*/
    				
         PreparedStatement ps = con1.prepareStatement(sql);

	                // Prepare the SQL statement
	               
	                    ps.setString(1, name);
	                    ps.setString(2, location);
	                    ps.setString(3, description);
	                    ps.setBlob(4, inputStream); // Store the file as a BLOB

	                    // Execute the update
			            int rowsInserted = ps.executeUpdate();
			            if (rowsInserted > 0) {
	                        System.out.println("A new place was inserted successfully!");
	                    }
	                    response.getWriter().println("Place details uploaded successfully!");
	               
	        } catch (Exception e) {
	            e.printStackTrace(); // Log the exception for debugging
	                response.sendRedirect("Upload1.jsp?error=Database error occurred. Please try again.");
	            }

	 }

	    // Helper method to get the file name from the uploaded Part
	    private String getFileName(Part part) {
	        String contentDisposition = part.getHeader("content-disposition");
	        for (String token : contentDisposition.split(";")) {
	            if (token.trim().startsWith("filename")) {
	                return token.substring(token.indexOf('=') + 2, token.length() - 1);
	            }
	        }
	        return null;
	    }
	}