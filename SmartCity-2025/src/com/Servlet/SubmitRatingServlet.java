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

import com.dao.DBConnection;

/**
 * Servlet implementation class SubmitRatingServlet
 */
@WebServlet("/SubmitRatingServlet")
public class SubmitRatingServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public SubmitRatingServlet() {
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
		// TODO Auto-generated method stub
		 // Get the hotel ID and rating from the request
		String hotelId = request.getParameter("hotelId");
        String rating = request.getParameter("rating");
        String comments = request.getParameter("comments");

        // Validate the rating
        int ratingInt = Integer.parseInt(rating);
        if (ratingInt < 1 || ratingInt > 5) {
            response.getWriter().write("Invalid rating. Please rate between 1 and 5.");
            return;
        }

        try {
            // Establish connection to the database
            Connection conn = DBConnection.connect();
            
            // SQL query to insert the rating into the database
            String insertRatingQuery = "INSERT INTO hotel_ratings (hotel_id, rating, comments) VALUES (?, ?, ?)";
            PreparedStatement statement = conn.prepareStatement(insertRatingQuery);
           
            statement.setString(1, hotelId);
            statement.setInt(2, ratingInt);
            statement.setString(3, comments);
            
            int rowsAffected = statement.executeUpdate();
            
           /* String hotelId = request.getParameter("id");*/
           
          /*  System.out.println("Booking Successful for Hotel ID: " + hotelId);*/
          
            if (rowsAffected > 0) {
                // If the rating was successfully inserted, redirect to a success page
                response.sendRedirect("RatingSuccess.jsp");
            } else {
                response.getWriter().write("Rating submission failed!");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            response.getWriter().write("An error occurred while submitting your rating.");
        }
    }
}