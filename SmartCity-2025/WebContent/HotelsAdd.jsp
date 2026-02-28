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
                <a class="nav-link" href="HotelsAdd.jsp">ADD HOTELS</a>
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
                <h4>USER GUIDE</h4>
                <!--  <h2>HOMEPAGE</h2>  -->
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
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 0;
        }
        .contact-us {
            background-color: #fff;
            padding: 50px 0;
        }
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 15px;
        }
        .sidebar-item {
            background: #f9f9f9;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }
        .contact-form h2 {
            font-size: 2em;
            margin-bottom: 20px;
            color: #333;
        }
        label {
            font-size: 1.1em;
            margin-bottom: 10px;
            display: block;
        }
        input[type="text"],
        input[type="number"],
        input[type="submit"],
        input[type="reset"] {
            width: 100%;
            padding: 10px;
            margin-bottom: 20px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }
        input[type="submit"],
        input[type="reset"] {
            width: auto;
            margin-right: 10px;
            cursor: pointer;
            padding: 12px 30px;
            border-radius: 5px;
        }
        input[type="submit"] {
            background-color: #4CAF50; /* Green for submit */
            color: white;
            border: none;
        }
        input[type="submit"]:hover {
            background-color: #45a049;
        }
        input[type="reset"] {
            background-color: #f44336; /* Red for reset */
            color: white;
            border: none;
        }
        input[type="reset"]:hover {
            background-color: #e53935;
        }
        .button-container {
            display: flex;
            gap: 10px; /* space between buttons */
            justify-content: center;
        }
        .col-lg-8 {
            max-width: 700px;
            margin: 0 auto;
        }
        .row {
            display: flex;
            justify-content: center;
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
                                <h2>Add a New Hotel</h2>
                                <form action="HotelsAdd" method="post" onsubmit="return validateForm()">
                                    <label for="name">Hotel Name:</label>
                                    <input type="text" id="name" name="name" required><br><br>
                                    
                                    <label for="location">Location:</label>
                                    <input type="text" id="location" name="location" required><br><br>
                                    
                                    <label for="rating">Rating (1-5):</label>
                                    <input type="number" id="rating" name="rating" step="0.1" min="1" max="5" required><br><br>
                                    
                                      <div class="button-container">
                                        <input type="submit" value="Add Hotel">
                                        <input type="reset" value="Reset">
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