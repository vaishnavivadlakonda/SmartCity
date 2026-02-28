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
                 <h2>NEWS INFORMATION</h2>
              </div>
            </div>
          </div>
        </div>
      </section>
    </div>
    
    <!-- Banner Ends Here -->
<style>
        .section-title {
            font-size: 1.5em;
            margin-bottom: 10px;
        }
        .city-select-container {
            margin-bottom: 20px;
        }
        .radio-group label {
            margin-right: 20px;
        }
        .back-button {
            background-color: #4CAF50;
            color: white;
            padding: 10px 20px;
            text-decoration: none;
            border-radius: 5px;
            font-size: 1em;
        }
        .back-button:hover {
            background-color: #45a049;
        }
    </style>

<script>
    // Function to toggle city sections based on selection
    function toggleCitySection(cityType) {
        // Hide both sections initially
        document.getElementById('indianCitiesSection').style.display = 'none';
        document.getElementById('foreignCitiesSection').style.display = 'none';

        // Show the selected section
        if (cityType === 'indian') {
            document.getElementById('indianCitiesSection').style.display = 'block';
        } else if (cityType === 'foreign') {
            document.getElementById('foreignCitiesSection').style.display = 'block';
        }
    }
</script>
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
                                    <h1>About City Information</h1>
                                    <h3>Select a City</h3>

                                    <!-- Form to submit data to servlet -->
                                    <form action="city" method="GET">
                                        <!-- Radio buttons to toggle between Indian and Foreign cities -->
                                        <div class="radio-group">
                                            <label class="radio-label">
                                                <input type="radio" name="cityType" value="indian" onclick="toggleCitySection('indian')" required> Indian Cities
                                            </label>
                                            <label class="radio-label">
                                                <input type="radio" name="cityType" value="foreign" onclick="toggleCitySection('foreign')" required> Foreign Cities
                                            </label>
                                        </div>

                                        <!-- Indian Cities Dropdown (initially hidden) -->
                                        <div id="indianCitiesSection" class="city-select-container">
                                            <h2 class="section-title">Indian Cities</h2>
                                            <label for="indianCities">Choose an Indian City:</label>
                                            <select id="indianCities" name="city">
                                                <option value="Hyderabad">Hyderabad</option>
                                                <option value="Bangalore">Bangalore</option>
                                                <option value="Mumbai">Mumbai</option>
                                                <option value="Delhi">Delhi</option>
                                                <option value="Chennai">Chennai</option>
                                                <option value="Kolkata">Kolkata</option>
                                                <option value="Jaipur">Jaipur</option>
                                                <option value="Goa">Goa</option>
                                                <option value="Pune">Pune</option>
                                                <option value="Lucknow">Lucknow</option>
                                            </select>
                                        </div>

                                        <!-- Foreign Cities Dropdown (initially hidden) -->
                                        <div id="foreignCitiesSection" class="city-select-container">
                                            <h2 class="section-title">Foreign Cities</h2>
                                            <label for="foreignCities">Choose a Foreign City:</label>
                                            <select id="foreignCities" name="city">
                                                <option value="New York">New York</option>
                                                <option value="Paris">Paris</option>
                                                <option value="Tokyo">Tokyo</option>
                                                <option value="London">London</option>
                                                <option value="Sydney">Sydney</option>
                                                <option value="Dubai">Dubai</option>
                                                <option value="Rome">Rome</option>
                                                <option value="Barcelona">Barcelona</option>
                                                <option value="Beijing">Beijing</option>
                                                <option value="Bangkok">Bangkok</option>
                                            </select>
                                        </div>

                                        <!-- Go Button to submit the form -->
                                        <button type="submit" class="go-button">Go</button>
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