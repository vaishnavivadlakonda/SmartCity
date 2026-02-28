<!DOCTYPE html>
<html lang="en">
<%@ page import="java.util.*, javax.servlet.*, javax.servlet.http.*, java.io.*" %>
<%@ page import="com.dao.DBConnection" %>
<%@ page import="java.sql.*" %>  <!-- This imports all the SQL-related classes, including SQLException -->
<%@page import="java.sql.PreparedStatement"%>
<%@page import="com.dao.DBConnection"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.ResultSet"%>
  <head>

    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <meta name="description" content="">
    <meta name="author" content="">
    <link href="https://fonts.googleapis.com/css?family=Roboto:100,100i,300,300i,400,400i,500,500i,700,700i,900,900i&display=swap" rel="stylesheet">
   <!--   <script src="https://cdn.tailwindcss.com"></script> -->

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
                <a class="nav-link" href="UserHome.jsp">Home
                  <span class="sr-only">(current)</span>
                </a>
              </li> 
              <li class="nav-item">
                <a class="nav-link" href="ViewPlace.jsp">VIEW PLACE</a>
              </li>
              
               <li class="nav-item">
                <a class="nav-link" href="viewHotels.jsp">HOTELS VIEW & BOOKING</a>
              </li>
              <li class="nav-item">
                <a class="nav-link" href="index.jsp">LOGOUT</a>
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
               <!--   <h2>HOMEPAGE</h2>  -->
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
        /* General Reset */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Roboto', sans-serif;
            background-color: #f8f9fa;
            color: #495057;
        }

        .container {
            width: 80%;
            margin: 50px auto;
        }

        .section-header {
            text-align: center;
            margin-bottom: 30px;
        }

        .section-header h1 {
            font-size: 2.5rem;
            font-weight: 500;
            color: #007bff;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        th, td {
            padding: 15px;
            text-align: left;
            border-bottom: 1px solid #dee2e6;
        }

        th {
            background-color: #007bff;
            color: #ffffff;
            font-weight: 600;
        }

        tr:hover {
            background-color: #f1f1f1;
        }

        td a {
            color: #007bff;
            text-decoration: none;
            padding: 8px 12px;
            border: 1px solid #007bff;
            border-radius: 4px;
            transition: background-color 0.3s ease;
        }

        td a:hover {
            background-color: #007bff;
            color: #ffffff;
        }

        .empty-message {
            text-align: center;
            font-size: 1.2rem;
            color: #6c757d;
            padding: 20px;
        }

        @media (max-width: 768px) {
            .container {
                width: 90%;
            }

            th, td {
                padding: 10px;
            }

            .section-header h1 {
                font-size: 2rem;
            }
        }
    </style>
    <script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
    <script>
        // Simulated backend request for demonstration
        $('form').on('submit', function(e) {
            e.preventDefault();

            var placeName = $('#placeName').val();
            $('#searchResults').show();
            $('#placeDetails').empty();

            // Simulated response (in a real scenario, you would fetch data from the server)
            if (placeName.toLowerCase() === 'taj mahal') {
                $('#placeDetails').html('<p><b>Taj Mahal</b> - Located in Agra, India, it is one of the most iconic historical places in the world, known for its white marble architecture.</p>');
            } else {
                $('#noResults').text('No place found with that name.');
            }
        });
    </script>
    <script>
    function validateForm() {
        var rating = document.getElementById('rating').value;
        if (rating > 5) {
            alert("Rating cannot be greater than 5.");
            return false;
        }
        return true;
    }
</script>
 
     <section class="contact-us">
    <div class="container">
        <div class="row">
            <div class="col-lg-12">
                <div class="down-contact">
                    <div class="row">
                        <div class="col-lg-8">
                            <div class="sidebar-item contact-form">
                               <h1><b>List of Hotels</b></h1>
                               
    <table border="1">
        <thead>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Location</th>
                <th>Rating</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <% 
                // Establish a database connection
                Connection con = DBConnection.connect(); 
                String query = "SELECT * FROM hotels";  // Query to select hotels
                PreparedStatement ps = con.prepareStatement(query);
                ResultSet rs = ps.executeQuery(); // Execute query
                
                // Loop through all rows in the result set and display each hotel in the table
                while (rs.next()) { // Change 'if' to 'while' to loop through all rows
            %>
                <tr>
                    <!-- Display the data for each hotel row -->
                    <td><%= rs.getInt("id") %></td> <!-- Fetch and display ID -->
                    <td><%= rs.getString("name") %></td> <!-- Fetch and display name -->
                    <td><%= rs.getString("location") %></td> <!-- Fetch and display location -->
                    <td><%= rs.getDouble("rating") %></td> <!-- Fetch and display rating -->
                    
                    <!-- Book Hotel Link with correct URL formatting -->
                    <td>
                        <a href="BookHotelServlet?id=<%= rs.getInt("id") %>&name=<%= rs.getString("name") %>&loc=<%= rs.getString("location") %>&rating=<%= rs.getDouble("rating") %>">
                            Book Hotel
                        </a>
                    </td>
                </tr>
            <% 
                } // End of while loop
                // Handle the case where no hotels are available
                if (!rs.isBeforeFirst()) {
            %>
                <tr>
                    <!-- <td colspan="5">No hotels available</td> -->
                </tr>
            <% 
                }

                // Close resources to prevent memory leaks
                rs.close();
                ps.close();
                con.close();
            %>
        </tbody>
    </table>
                                    </div>
                                </form>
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