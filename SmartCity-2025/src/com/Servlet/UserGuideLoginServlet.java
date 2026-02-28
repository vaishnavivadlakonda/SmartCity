package com.Servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.DBConnection;

/**
 * Servlet implementation class UserGuideLoginServlet
 */
@WebServlet("/UserGuideLoginServlet")
public class UserGuideLoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public UserGuideLoginServlet() {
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
		
		PrintWriter pw = response.getWriter();
		String uid = request.getParameter("email");
		String pwd = request.getParameter("password");
		HttpSession session = request.getSession();
	    System.out.println("username and password"+uid+pwd);
		
		Connection con=DBConnection.connect();
			try {
				String sql = "select * from userguide where email='"+uid+"' and password='"+pwd+"'";
				if(DBConnection.getData(sql) == true){
					session.setAttribute("email", uid);
					sql = "select name from userguide where email='"+uid+"'";
					String name = DBConnection.getName(sql);
					session.setAttribute("name", name);
					response.sendRedirect("UserGuideHome.jsp");
				}
				else{
					Statement st=con.createStatement();
				    int i=st.executeUpdate("insert into unauthorised values(0,'"+uid+"','UnAuthorised') ");
				    pw.println("<script type=\"text/javascript\">");
					pw.println("alert('Un-Authorised Access Detected...');");
					pw.println("window.location='UserGuideLogin.jsp';</script>");
			}
			}catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
	}

}