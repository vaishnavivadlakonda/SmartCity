package com.Servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.bean.Hotel;

/**
 * Servlet implementation class ViewHotelsServlet
 */
@WebServlet("/ViewHotelsServlet")
public class ViewHotelsServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ViewHotelsServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
	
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

    // SQL query to retrieve all hotels
    String query = "SELECT * FROM hotels";

    List<HotelsAdd> hotelList = new ArrayList<>();

   /* try {
        // Establish connection
        Connection conn = DriverManager.getConnection(dbURL, dbUsername, dbPassword);
        Statement statement = conn.createStatement();
        ResultSet resultSet = statement.executeQuery(query);

        // Process the result set
        while (resultSet.next()) {
            int id = resultSet.getInt("id");
            String name = resultSet.getString("name");
            String location = resultSet.getString("location");
            double rating = resultSet.getDouble("rating");

         // Create a new HotelsAdd object and add it to the list
            HotelsAdd hotel = new HotelsAdd(id, name, location, rating);
            hotelList.add(hotel);
        }

        // Log the fetched hotels to confirm data retrieval
        System.out.println("Hotels Retrieved: " + hotelList.size());
    } catch (SQLException e) {
        e.printStackTrace();
    }

    // Set the hotel list as a request attribute to pass to JSP
    request.setAttribute("hotelList", hotelList);

    // Forward to the JSP page to display hotels
    RequestDispatcher dispatcher = request.getRequestDispatcher("viewHotels.jsp");
    dispatcher.forward(request, response);
}*/
    // SQL Query to select all hotels
    String selectSQL = "SELECT * FROM hotels;";

    try (Connection conn = DriverManager.getConnection(dbURL, dbUsername, dbPassword);
         Statement statement = conn.createStatement();
         ResultSet rs = statement.executeQuery(selectSQL)) {
    	
    	 request.setAttribute("hotels", rs);
        // Fetch hotels from the result set and add to the list
       /* while (rs.next()) {
            Hotel hotel = new Hotel();
            hotel.setId(rs.getInt("id"));
            hotel.setName(rs.getString("name"));
            hotel.setLocation(rs.getString("location"));
            hotel.setRating(rs.getDouble("rating"));
            hotel.add(hotel);
        }*/

        // Set the hotels list as a request attribute
       // request.setAttribute("hotels", hotelList);

        // Forward the request to the JSP page
        RequestDispatcher dispatcher = request.getRequestDispatcher("viewHotels.jsp");
        dispatcher.forward(request, response);

    } catch (SQLException e) {
        e.printStackTrace();
        response.sendRedirect("error.jsp");
    }
}



	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
	}

}
