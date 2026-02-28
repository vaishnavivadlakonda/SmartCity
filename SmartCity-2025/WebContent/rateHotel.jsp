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
        body {
            font-family: 'Arial', sans-serif;
            background-color: #f5f5f5;
            margin: 0;
            padding: 0;
        }

        .contact-us {
            background-color: #ffffff;
            padding: 50px 0;
        }

        .container {
            width: 70%;
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
        }

        .section-header {
            text-align: center;
            margin-bottom: 50px;
        }

        h2 {
            font-size: 2.5rem;
            font-weight: bold;
            color: #333;
            margin-bottom: 20px;
        }

        form {
            background-color: #f8f9fa;
            padding: 40px;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            text-align: left;
        }

        label {
            font-size: 1rem;
            color: #333;
            margin-bottom: 10px;
            display: block;
        }

        input[type="number"], textarea {
            width: 100%;
            padding: 12px;
            margin: 10px 0 20px 0;
            border-radius: 5px;
            border: 1px solid #ddd;
            font-size: 1rem;
        }

        input[type="submit"], input[type="reset"] {
            padding: 12px 20px;
            font-size: 1rem;
            background-color: #007bff;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        input[type="submit"]:hover, input[type="reset"]:hover {
            background-color: #0056b3;
        }

        textarea {
            resize: vertical;
            height: 150px;
        }

        .form-actions {
            display: flex;
            justify-content: space-between;
        }

        .form-actions input {
            width: 48%;
        }

        @media (max-width: 768px) {
            .container {
                width: 90%;
            }

            h2 {
                font-size: 2rem;
            }

            input[type="submit"], input[type="reset"] {
                font-size: 1rem;
                padding: 10px 15px;
            }
        }
    </style>
    <script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
    
  <script>
        function validateRating() {
            const rating = document.getElementById("rating").value;
            
            if (rating < 1 || rating > 5) {
                alert("Please provide a rating between 1 and 5.");
                return false; // Prevent form submission
            }
            return true; // Allow form submission
        }
    </script>
 
    <section class="contact-us">
    <div class="container">
        <div class="section-header">
            <h2>Rate the Hotel</h2>
            <!-- Debug to see if hotelId is being passed correctly -->
<%= request.getAttribute("hotelId") != null ? request.getAttribute("hotelId") : "No hotelId found" %>
    
    <!-- <form action="SubmitRatingServlet" method="POST" onsubmit="return validateRating()"> -->
        <form action="SubmitRatingServlet" method="POST">
        <!-- Pass hotelId as a hidden field -->
      
        
        <input type="hidden" name="hotelId" value="<%= request.getAttribute("hotelId") %>" />
        
        <label for="rating">Rate the Hotel (1-5):</label>
        <input type="number" id="rating" name="rating" min="1" max="5" required />
        <br><br>
        
        <label for="comments">Comments:</label>
        <textarea id="comments" name="comments" placeholder="Leave your feedback here..."></textarea>
        <br><br>
        
        <input type="submit" value="Submit Rating" />
        <input type="Reset" value="Reset " />
    </form>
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