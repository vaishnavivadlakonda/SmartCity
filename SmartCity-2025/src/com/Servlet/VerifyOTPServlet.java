package com.Servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * Servlet implementation class VerifyOTPServlet
 */
@WebServlet("/VerifyOTPServlet")
public class VerifyOTPServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public VerifyOTPServlet() {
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
		 HttpSession session = request.getSession();
	        String enteredOTP = request.getParameter("otp");

	        // Retrieve OTP and expiration time from session
	        String storedOTP = (String) session.getAttribute("otp");
	        Long otpExpirationTime = (Long) session.getAttribute("otpExpiration");

	        if (storedOTP == null || otpExpirationTime == null) {
	            response.sendRedirect("AdminLogin.jsp?error=Session expired. Please log in again.");
	            return;
	        }

	        long currentTime = System.currentTimeMillis();
	        
	        // Check if OTP has expired
	        if (currentTime > otpExpirationTime) {
	            response.sendRedirect("AdminLogin.jsp?error=OTP expired. Please log in again.");
	            return;
	        }

	        // Validate OTP
	        if (storedOTP.equals(enteredOTP)) {
	            // OTP is correct, grant access
	            response.sendRedirect("AdminHome.jsp"); // Redirect to admin dashboard
	        } else {
	            // Incorrect OTP
	            response.sendRedirect("VerifyOTP.jsp?error=Invalid OTP. Please try again.");
	        }
	    }
	}
	