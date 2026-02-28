<!DOCTYPE html>
<html lang="en">
<%@ page import="java.util.*, javax.servlet.*, javax.servlet.http.*, java.io.*" %>
  <head>

    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <meta name="description" content="">
    <meta name="author" content="">
    <link href="https://fonts.googleapis.com/css?family=Roboto:100,100i,300,300i,400,400i,500,500i,700,700i,900,900i&display=swap" rel="stylesheet">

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
          <a class="navbar-brand" href="index.html"><h2>Smart City<em>.</em></h2></a>
          <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarResponsive" aria-controls="navbarResponsive" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
          </button>
            <div class="collapse navbar-collapse" id="navbarResponsive">
            <ul class="navbar-nav ml-auto">
              <li class="nav-item active">
                <a class="nav-link" href="AdminHome.jsp">Home
                  <span class="sr-only">(current)</span>
                </a>
              </li> 
              <li class="nav-item">
                <a class="nav-link" href="AddUserGuideRegister.jsp">Add User Guide</a>
              </li>
              <li class="nav-item">
                <a class="nav-link" href="Upload1.jsp">Add Places</a>
              </li>
              <li class="nav-item">
                <a class="nav-link" href="Aboutcity.jsp">About City Information</a>
              </li>
              <li class="nav-item">
                <a class="nav-link" href="index.jsp">Logout</a>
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
                <h4>ADMIN</h4>
                <h2>USER GUIDE</h2>
              </div>
            </div>
          </div>
        </div>
      </section>
    </div>
    
    <!-- Banner Ends Here -->
<style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            padding-top: 50px;
        }

        .contact-us {
            background-color: #fff;
            padding: 50px 0;
            box-shadow: 0px 4px 6px rgba(0, 0, 0, 0.1);
        }

        .sidebar-heading {
            text-align: center;
            margin-bottom: 30px;
        }

        .sidebar-heading h2 {
            font-size: 30px;
            font-weight: bold;
            color: #333;
            text-transform: uppercase;
        }

        .contact-form {
            background-color: #f9f9f9;
            padding: 40px;
            border-radius: 8px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
        }

        .contact-form .form-group {
            margin-bottom: 20px;
        }

        .contact-form label {
            font-size: 16px;
            font-weight: 600;
            color: #333;
        }

        .contact-form input[type="text"],
        .contact-form input[type="email"],
        .contact-form input[type="number"],
        .contact-form input[type="tel"],
        .contact-form input[type="password"],
        .contact-form input[type="submit"],
        .contact-form input[type="reset"] {
            width: 100%;
            padding: 12px;
            margin: 10px 0;
            border: 1px solid #ddd;
            border-radius: 5px;
            box-sizing: border-box;
        }

        .contact-form input[type="submit"] {
            background-color: #28a745;
            color: #fff;
            border: none;
            cursor: pointer;
        }

        .contact-form input[type="submit"]:hover {
            background-color: #218838;
        }

        .contact-form input[type="reset"] {
            background-color: #6c757d;
            color: #fff;
            border: none;
            cursor: pointer;
        }

        .contact-form input[type="reset"]:hover {
            background-color: #5a6268;
        }

        .text-center {
            text-align: center;
        }

        .map-container {
            margin-top: 50px;
        }

        /* Button in one line */
        .button-container {
            display: flex;
            justify-content: space-between;
        }

        .button-container input {
            width: 48%;  /* Give each button half the width */
        }

        /* Add custom spacing */
        .spacer {
            margin-bottom: 100px;
        }

        /* Responsive design for mobile screens */
        @media (max-width: 767px) {
            .contact-form {
                padding: 30px;
            }

            .button-container {
                flex-direction: column; /* Stack the buttons on mobile */
            }

            .button-container input {
                width: 100%;  /* Make buttons full-width on smaller screens */
                margin-bottom: 10px;  /* Add space between stacked buttons */
            }
        }
    </style>
  <!-- Contact Us Section -->
    <section class="contact-us">
        <div class="container">
            <div class="row">
                <div class="col-lg-12">
                    <div class="down-contact">
                        <div class="row">
                            <div class="col-lg-8">
                                <div class="sidebar-item contact-form">
                                    <div class="sidebar-heading">
                                        <h2>User Guide REGISTER</h2>
                                    </div>

                                    <!-- Form starts here -->
                                    <form action="UserGuideRegisterServlet" method="post" enctype="multipart/form-data">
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

                                        <div class="form-group">
                                            <label for="Area">Guide Area:</label>
                                            <input type="text" class="form-control" id="Area" name="Area" required>
                                        </div>

                                       <!-- Buttons on the same line -->
                                        <div class="button-container">
                                            <input type="submit" class="btn btn-green" value="Sign Up">
                                            <input type="reset" class="btn btn-secondary" value="Reset">
                                        </div>
                                    </form>
 
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br>
                <div class="col-lg-12">
                    <div id="map" class="map-container">
                        <!-- Optional: Google Maps iframe or map -->
                        <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3710.611411870813!2d78.4566648!3d17.4244593!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3bcb9c22c59fe6ff%3A0xf4c9bcf2f17d0cfc!2sSomajiguda!5e0!3m2!1sen!2sin!4v1632467863554!5m2!1sen!2sin" width="100%" height="450" frameborder="0" style="border:0" allowfullscreen></iframe>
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