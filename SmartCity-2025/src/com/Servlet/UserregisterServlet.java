package com.Servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.bean.UserRegister;
import com.dao.DBConnection;

/**
 * Servlet implementation class UserregisterServlet
 */
@WebServlet("/UserregisterServlet")
public class UserregisterServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public UserregisterServlet() {
		super();
		// TODO Auto-generated constructor stub
	}

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doGet(HttpServletRequest request,
			HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doPost(HttpServletRequest request,
			HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		PrintWriter o = response.getWriter();
		String Name = request.getParameter("name");
		String Email = request.getParameter("email");
		String age = request.getParameter("age");
		String gender = request.getParameter("gender");
		String contact = request.getParameter("contact");
		String password = request.getParameter("password");
		String Area = request.getParameter("Area");
		
		String sql = "insert into userregister values(?,?,?,?,?,?,?)";
		// int i1=DBConnection.RegisterData(sql, ub1);

		try {

			Connection con = DBConnection.connect();
			PreparedStatement ps = con.prepareStatement(sql);
			ps.setString(1, Name);
			ps.setString(2, Email);

			ps.setString(3, age);

			ps.setString(4, gender);
			ps.setString(5, contact);
			ps.setString(6, password);
			ps.setString(7, Area);

			int i = ps.executeUpdate();

			if (i > 0) {
				o.println("<script type=\"text/javascript\">");
				o.println("alert('Register Successfully ');");
				o.println("window.location='UserLogin.jsp';</script>");
			} else {
				o.println("<script type=\"text/javascript\">");
				o.println("alert('Please enter valid Details/Already Exist');");
				o.println("window.location='UserRegister.jsp';</script>");
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

}
