package com.Servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.text.SimpleDateFormat;
import java.util.Date;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.DBConnection;

/**
 * Servlet implementation class BookHotelServlet
 */
@WebServlet("/BookHotelServlet")
public class BookHotelServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public BookHotelServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		 // Get the hotel ID from the request
        String hotelId = request.getParameter("id");
        
        String name=request.getParameter("name");
        String loc=request.getParameter("loc");
        String rati=request.getParameter("rating");
				
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd"); // Format of the date
        String date=sdf.format(new Date()); 
            try {
                // Establish connection
                Connection conn = DBConnection.connect();
                
                // SQL query to insert a booking
                String bookingQuery = "INSERT INTO bookings VALUES (0,?, ?, ?)";
                PreparedStatement statement = conn.prepareStatement(bookingQuery);
               statement.setString(1, hotelId);
               statement.setString(2, date);
               statement.setString(3, name);
                int rowsAffected = statement.executeUpdate();

                if (rowsAffected > 0) {
                    // Booking was successful, forward to rate hotel page
                    request.setAttribute("hotelId", hotelId);
                    RequestDispatcher dispatcher = request.getRequestDispatcher("BookingSucess.jsp");
                    dispatcher.forward(request, response);
                } else {
                    response.getWriter().write("Booking failed!");
                }
            } catch (SQLException e) {
                e.printStackTrace();
            }
            
    }


	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
	}

}
