<!DOCTYPE html>
<html lang="en">
<%@ page import="java.util.*, javax.servlet.*, javax.servlet.http.*, java.io.*" %>
<%@ page import="com.dao.DBConnection" %>
<%@ page import="java.sql.*" %>  <!-- This imports all the SQL-related classes, including SQLException -->
  <head>

    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <meta name="description" content="">
    <meta name="author" content="">
    <link href="https://fonts.googleapis.com/css?family=Roboto:100,100i,300,300i,400,400i,500,500i,700,700i,900,900i&display=swap" rel="stylesheet">
     <!-- <script src="https://cdn.tailwindcss.com"></script> -->

    <title>Stand Blog - Contact Page</title>

    <!-- Bootstrap core CSS -->
    <link href="vendor/bootstrap/css/bootstrap.min.css" rel="stylesheet">


    <!-- Additional CSS Files -->
    <link rel="stylesheet" href="assets/css/fontawesome.css">
    <link rel="stylesheet" href="assets/css/templatemo-stand-blog.css">
    <link rel="stylesheet" href="assets/css/owl.css">
<!--

TemplateMo 551 Stand Blog

https://templatemo.com/tm-551-stand-blog

-->
  </head>

  <body>

    <!-- ***** Preloader Start ***** -->
    <div id="preloader">
        <div class="jumper">
            <div></div>
            <div></div>
            <div></div>
        </div>
    </div>  
    <!-- ***** Preloader End ***** -->

    <!-- Header -->
    <header class="">
      <nav class="navbar navbar-expand-lg">
        <div class="container">
          <a class="navbar-brand" href="index.html"><h2>SMART CITY<em>.</em></h2></a>
          <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarResponsive" aria-controls="navbarResponsive" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
          </button>
          <div class="collapse navbar-collapse" id="navbarResponsive">
            <ul class="navbar-nav ml-auto">
              <li class="nav-item active">
                <li class="nav-item active">
                <a class="nav-link" href="index.jsp">Home
                  <span class="sr-only">(current)</span>
                </a>
              </li> 
              <li class="nav-item">
                <a class="nav-link" href="AdminLogin.jsp">ADMIN</a>
              </li>
              <li class="nav-item">
                <a class="nav-link" href="UserRegister.jsp">USER REGISTER</a>
              </li>
                <li class="nav-item">
                <a class="nav-link" href="UserLogin.jsp">USER LOGIN</a>
              </li>
              <li class="nav-item">
                <a class="nav-link" href="UserGuideLogin.jsp">USER GUIDES LOGIN</a>
              </li>
              <li class="nav-item">
                <a class="nav-link" href="contact.html">Contact Us</a>
              </li>
            </ul>
          </div>
        </div>
      </nav>
    </header>

    <!-- Page Content -->
    <!-- Banner Starts Here -->
    <div class="heading-page header-text">
      <section class="page-heading">
        <div class="container">
          <div class="row">
            <div class="col-lg-12">
              <div class="text-content">
                <h4>USER</h4>
                  <h2>REGISTER</h2>
              </div>
            </div>
          </div>
        </div>
      </section>
    </div>
    
    <!-- Banner Ends Here -->
    <style>
    <style>
        body {
            font-family: Arial, sans-serif;
            padding: 20px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-control {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }
    </style>
    </style>
  <style>
  /* Ensure dropdown visibility and prevent clipping */
.contact-us {
    padding: 40px 0;
    background-color: #f8f9fa;
}

.contact-form {
    background: #fff;
    padding: 20px;
    border-radius: 8px;
    box-shadow: 0px 4px 6px rgba(0, 0, 0, 0.1);
    width: 100%;
    position: relative;
    z-index: 10; /* Make sure dropdown appears above other elements */
}

.contact-form h2 {
    font-size: 28px;
    color: #333;
    margin-bottom: 20px;
}

.form-group {
    margin-bottom: 20px;
    width: 100%;
    position: relative;
}

.form-group input, .form-group select {
    width: 100%;
    padding: 12px;
    font-size: 16px;
    border-radius: 5px;
    border: 1px solid #ddd;
    box-sizing: border-box;
}

/* Styling for select dropdown */
.form-group select {
    position: relative;
    z-index: 10; /* Ensure it appears above other elements */
    background-color: #fff;
    max-height: 300px; /* Add a max-height if the dropdown is too large */
    overflow-y: auto; /* Allow scrolling if dropdown is too large */
}

/* Ensure no clipping */
.form-group, .contact-form {
    overflow: visible !important;
}

/* Ensure dropdown does not overflow */
select.form-control {
    z-index: 9999 !important; /* Force dropdown to show on top */
}

.btn-green {
    background-color: #28a745;
    color: white;
}

.btn-secondary {
    background-color: #6c757d;
    color: white;
}

.button-container {
    display: flex;
    justify-content: space-between;
}

/* Ensure container does not clip the dropdown */
.container {
    width: 100%;
    max-width: 1200px;
    margin: 0 auto;
}
  </style>
  <script>
  $(document).ready(function() {
	    $('.form-group select').on('focus', function() {
	        $(this).css('z-index', '9999'); // Bring the dropdown to the front
	    }).on('blur', function() {
	        $(this).css('z-index', '1'); // Reset z-index when not focused
	    });
	});
  
  
  
  </script>
 
     <section class="contact-us">
        <div class="container">
            <div class="row">
                <div class="col-lg-12">
                    <div class="down-contact">
                        <div class="row">
                            <div class="col-lg-8">
                                <div class="sidebar-item contact-form">
                                    <div class="sidebar-heading">
                                        <h2>User  REGISTER</h2>
                                    </div>

                                    <!-- Form starts here -->
                                    <form action="UserregisterServlet" method="post">
                                        <div class="row">
                                            <div class="col-sm-6">
                                                <div class="form-group">
                                                    <label for="Name">Name:</label>
                                                    <input type="text" name="name" placeholder="Enter your name" required />
                                                </div>
                                            </div>
                                            <div class="col-sm-6">
                                                <div class="form-group">
                                                    <label for="Email">E-mail:</label>
                                                    <input type="email" name="email" placeholder="Enter your email" required />
                                                </div>
                                            </div>
                                        </div>

                                        <div class="form-group">
                                            <label for="age">Age:</label>
                                            <input type="number" class="form-control" id="age" name="age" required>
                                        </div>

                                        <div class="form-group">
                                            <label for="gender">Gender:</label>
                                            <input type="text" class="form-control" id="gender" name="gender" required>
                                        </div>

                                        <div class="form-group">
                                            <label for="contact">Contact No:</label>
                                            <input type="tel" class="form-control" id="contact" name="contact" required>
                                        </div>

                                        <div class="form-group">
                                            <label for="password">Password:</label>
                                            <input type="password" class="form-control" id="password" name="password" required>
                                        </div>

                                        <div class="mb-4">
             <!--    <label for="guidance" class="block text-sm font-medium text-gray-700">Select Your Preferred Area for Guidance:</label> -->
               <!--  <select id="guidance" class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm p-2"> -->
                    <option>Select Guide</option>
        
        <% 
            // JDBC variables
            Connection conn = null;
            PreparedStatement stmt = null;
            ResultSet rs = null;

            // Database connection details (Update these with your credentials)
            String dbURL = "jdbc:mysql://localhost:3306/Smartcity-2025";
            String dbUser = "root";
            String dbPassword = "root";

            try {
            	Class.forName("com.mysql.jdbc.Driver");
                // Step 1: Establish connection to the database
                conn = DriverManager.getConnection(dbURL, dbUser, dbPassword);

                // Step 2: SQL Query to fetch areas from the userguide table
                String query = "SELECT  area FROM userguide";  // Modify table name and column if needed

                // Step 3: Execute the query
                stmt = conn.prepareStatement(query);
                rs = stmt.executeQuery();

                // Step 4: Start of select dropdown
                out.print("<select class='form-control' id='Area' name='Area' required>");
                out.print("<option value=''>Select Guide</option>");  // Default empty option

                // Step 5: Loop through result set and populate dropdown options
                while (rs.next()) {
                    String area = rs.getString("area");  // Retrieve area value
                    out.print("<option value='" + area + "'>" + area + "</option>");
                }
                out.print("</select>");
            } catch (SQLException e) {
                e.printStackTrace();
                out.print("<p>Error: " + e.getMessage() + "</p>");
            } finally {
                try {
                    // Close resources to prevent memory leak
                    if (rs != null) rs.close();
                    if (stmt != null) stmt.close();
                    if (conn != null) conn.close();
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
        %>
        
    </div>

    

                                    <div class="flex justify-between">
                <button type="submit" class="bg-green-500 text-white font-bold py-2 px-4 rounded-md">SIGN UP</button>
                <button type="reset" class="bg-gray-500 text-white font-bold py-2 px-4 rounded-md">RESET</button>
            </div>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>  
            </div>
        </div>
    </div>
</section>
    
   <footer>
      <div class="container">
        <div class="row">
          <div class="col-lg-12">
            <ul class="social-icons">
              <li><a href="https://www.facebook.com/login/">Facebook</a></li>
              <li><a href="https://x.com/i/flow/login">Twitter</a></li>
              
              <li><a href="https://www.linkedin.com/login?fromSignIn=true&trk=guest_homepage-basic_nav-header-signin">Linkedin</a></li>
             
            </ul>
          </div>
          <div class="col-lg-12">
            <div class="copyright-text">
              <p>Copyright 2025 java Team co.
                    
                 | Design: <a rel="nofollow" href="####" target="_parent">Ahmed</a></p>
            </div>
          </div>
        </div>
      </div>
    </footer>


    <!-- Bootstrap core JavaScript -->
    <script src="vendor/jquery/jquery.min.js"></script>
    <script src="vendor/bootstrap/js/bootstrap.bundle.min.js"></script>

    <!-- Additional Scripts -->
    <script src="assets/js/custom.js"></script>
    <script src="assets/js/owl.js"></script>
    <script src="assets/js/slick.js"></script>
    <script src="assets/js/isotope.js"></script>
    <script src="assets/js/accordions.js"></script>

    <script language = "text/Javascript"> 
      cleared[0] = cleared[1] = cleared[2] = 0; //set a cleared flag for each field
      function clearField(t){                   //declaring the array outside of the
      if(! cleared[t.id]){                      // function makes it static and global
          cleared[t.id] = 1;  // you could use true and false, but that's more typing
          t.value='';         // with more chance of typos
          t.style.color='#fff';
          }
      }
    </script>

  </body>
</html>