package com.Servlet;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.bean.UserGuideRegister;


import com.dao.DBConnection;

/**
 * Servlet implementation class UserGuideRegisterServlet
 */
@MultipartConfig
@WebServlet("/UserGuideRegisterServlet")
public class UserGuideRegisterServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public UserGuideRegisterServlet() {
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
		PrintWriter o = response.getWriter();
		String Name = request.getParameter("name");
		String Email = request.getParameter("email");
		String age = request.getParameter("age");
		String gender = request.getParameter("gender");
		String contact = request.getParameter("contact");
		String password = request.getParameter("password");
		String Area=request.getParameter("Area");
		UserGuideRegister ub = new UserGuideRegister();
	
		ub.setName(Name);
		ub.setEmail(Email);
		ub.setAge(age);
		ub.setGender(gender);
		ub.setContact(contact);
		ub.setPassword(password);
		ub.setArea(Area);
		System.out.println("Hi"+Name);
		System.out.println("Name: " + ub.getName());
		System.out.println("Email: " + ub.getEmail());
		String sql = "insert into userguide values(?,?,?,?,?,?,?)";
		int i1=DBConnection.UserGuide1(sql, ub);
	/*	int i = DBConnection.UserGuide1( sql, ub);*/
		if(i1 > 0){
			o.println("<script type=\"text/javascript\">");
			o.println("alert('Register Successfully ');");
			/*o.println("window.location='UserGuideLogin.jsp';</script>");*/
		}else{
			o.println("<script type=\"text/javascript\">");
			o.println("alert('Please enter valid Details/Already Exist');");
			o.println("window.location='AddUserGuideRegister.jsp';</script>");
		}
		}
	}

