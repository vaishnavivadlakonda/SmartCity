package com.dao;

import java.sql.Connection;

import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import com.bean.UserRegister;
import com.bean.UserGuideRegister;

public class DBConnection {

	public static Connection connect() {
		Connection con = null;
		try {
			Class.forName("com.mysql.jdbc.Driver");
			con = DriverManager.getConnection("jdbc:mysql://localhost:3306/Smartcity-2025","root", "root");

			return con;
		} catch (ClassNotFoundException e) {
			e.printStackTrace();
			return con;
		} catch (SQLException e) {
			// TODO: handle exception
			e.printStackTrace();
			return con;
		}

	}
	public static int UserGuide1(String sql, UserGuideRegister ub) {
	    int i = 0;
	    Connection con = connect();  // Get the connection from the connect method
	    
	    if (con == null) {
	        System.out.println("Failed to establish database connection. Exiting method.");
	        return i;  // Early exit if connection is null
	    }
	    // Debugging: Log the values being inserted
        System.out.println("Inserting user guide data...");
        System.out.println("Name: " + ub.getName());
        System.out.println("Email: " + ub.getEmail());
        System.out.println("Age: " + ub.getAge());
        System.out.println("Gender: " + ub.getGender());
        System.out.println("Contact: " + ub.getContact());
        System.out.println("Password: " + ub.getPassword());
        System.out.println("Area: " + ub.getArea());

	    try {
	        PreparedStatement ps = con.prepareStatement(sql);  // Proceed if connection is valid
	       /* ps.setString(1, ub.getName());
	        ps.setString(2, ub.getEmail());*/
	        ps.setString(1,ub.getName());
	        ps.setString(2, ub.getEmail());
	        ps.setString(3, ub.getAge());
	        ps.setString(4, ub.getGender());
	        ps.setString(5, ub.getContact());
	        ps.setString(6, ub.getPassword());
	        ps.setString(7, ub.getArea());
	        
	        i = ps.executeUpdate();
	        System.out.println("User guide data inserted successfully.");
	        ps.close();
	        con.close();  // Ensure to close resources
	    } catch (SQLException e) {
	        System.out.println("Error executing SQL: " + e.getMessage());
	        e.printStackTrace();
	    }
	    return i;
	}
	public static int RegisterData(String sql, UserRegister ub1) {
	    int i = 0;
	    
	    try{
	    Connection con = connect();  // Get the connection from the connect method

	    /*if (con == null) {
	        System.out.println("Failed to establish database connection. Exiting method.");
	        return i;  // Early exit if connection is null
	    }
	    // Debugging: Log the values being inserted
        System.out.println("Inserting user Registration data...");
        System.out.println("Name: " + ub1.getName());
        System.out.println("Email: " + ub1.getEmail());
        System.out.println("Age: " + ub1.getAge());
        System.out.println("Gender: " + ub1.getGender());
        System.out.println("Contact: " + ub1.getContact());
        System.out.println("Password: " + ub1.getPassword());
        System.out.println("Area: " + ub1.getArea());*/

	    
	        PreparedStatement ps = con.prepareStatement(sql);  // Proceed if connection is valid
	       /* ps.setString(1, ub.getName());
	        ps.setString(2, ub.getEmail());*/
	        ps.setString(1,ub1.getName());
	        ps.setString(2, ub1.getEmail());
	        ps.setString(3, ub1.getAge());
	        ps.setString(4, ub1.getGender());
	        ps.setString(5, ub1.getContact());
	        ps.setString(6, ub1.getPassword());
	        ps.setString(7, ub1.getArea());
	        
	        i = ps.executeUpdate();
	        System.out.println("User Register data inserted successfully.");
	        // Ensure to close resources
	    }catch(Exception e){
	    	e.printStackTrace();
	    }
	    return i;
	}
	 public static String getName(String sql) {
			// TODO Auto-generated method stub
			String name ="";
			Connection con = connect();
			try {
				PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery();
				if(rs.next()){
					name = rs.getString(1);
				}
				rs.close();
				ps.close();
				con.close();
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
			return name;

		}
	 public static boolean getData(String sql) {
			// TODO Auto-generated method stub
			boolean b = false;
			Connection con = connect();
			try {
				PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery();
				b = rs.next();
				rs.close();
				ps.close();
				con.close();
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
			return b;
		}
		public static int UserGuide(String sql, UserGuideRegister ub) {
			// TODO Auto-generated method stub
			return 0;
		}
}