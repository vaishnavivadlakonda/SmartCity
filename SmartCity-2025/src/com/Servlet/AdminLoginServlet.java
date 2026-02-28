package com.Servlet;

import java.io.IOException;
import java.util.Random;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * Servlet implementation class AdminLoginServlet
 */
@WebServlet("/AdminLoginServlet")
public class AdminLoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public AdminLoginServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
    private static final String USERNAME = "admin"; // Static username
    private static final String PASSWORD = "admin"; // Static password
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		  String username = request.getParameter("username");
	        String password = request.getParameter("password");

	        if (USERNAME.equals(username) && PASSWORD.equals(password)) {
	            // Generate OTP and expiration time (2 minutes)
	            String otp = generateOTP();
	            long expirationTime = System.currentTimeMillis() + 2 * 60 * 1000; // 2 minutes

	            // Store OTP and expiration time in session
	            HttpSession session = request.getSession();
	            session.setAttribute("otp", otp);
	            session.setAttribute("otpExpiration", expirationTime);

	            // Send OTP to user (simulate it by printing to console)
	            System.out.println("Generated OTP: " + otp);

	            // Redirect to OTP verification page
	            response.sendRedirect("VerifyOTP.jsp");
	        } else {
	            // Invalid credentials, show error message
	            response.sendRedirect("AdminLogin.jsp?error=Invalid credentials");
	        }
	    }

	    private String generateOTP() {
	        Random random = new Random();
	        int otp = 100000 + random.nextInt(900000); // Generate a 6-digit OTP
	        return String.valueOf(otp);
	    }
	}
	
