<!DOCTYPE html>
<html lang="en">
<%@ page import="java.time.LocalDate" %>
<%@ page import="java.time.format.DateTimeFormatter" %>

  <head>

    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <meta name="description" content="">
    <meta name="author" content="TemplateMo">
    <link href="https://fonts.googleapis.com/css?family=Roboto:100,100i,300,300i,400,400i,500,500i,700,700i,900,900i&display=swap" rel="stylesheet">

    <title>Smart City </title>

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
            </ul>
          </div>
        </div>
      </nav>
    </header>

    <!-- Page Content -->
    <!-- Banner Starts Here -->
    <div class="main-banner header-text">
      <div class="container-fluid">
        <div class="owl-banner owl-carousel">
          <div class="item">
          <!--   <img src="assets/images/banner-item-01.jpg" alt=""> -->
                <img src="assets/images/kashmir photo.jfif" alt="Jammu and Kashmir"> 
            <div class="item-content">
              <div class="main-content">
                <div class="meta-category">
                  <span>JAMMU AND KASHMIR</span>
                </div>
                <a href="post-details.jsp"><h4>About Kashmir</h4></a>
                <ul class="post-info">
                  <li><a href="#">Admin</a></li>
                 <%
            // Get the current date
            LocalDate currentDate = LocalDate.now();
            
            // Format the date to "Month Day, Year"
            DateTimeFormatter formatter = DateTimeFormatter.ofPattern("MMMM dd, yyyy");
            String formattedDate = currentDate.format(formatter);
        %>
        <%= formattedDate %>
                  <li><a href="#">12 Comments</a></li>
                </ul>
              </div>
            </div>
          </div>
          <div class="item">
            <img src="assets/images/licensed-image.jfif" alt="">
            <div class="item-content">
              <div class="main-content">
                <div class="meta-category">
                  <span>Santorini, Greece</span>
                </div>
                <a href="post-details1.jsp"><h4>Santorini is an iconic destination in the Aegean Sea</h4></a>
                <ul class="post-info">
                  <li><a href="#">Admin</a></li>
                  <div class="container">
      <h3>Current Date : <%= formattedDate %></h3>
     <!--  <h3>Current Date : <span id="js-date"></span></h3> -->
    </div>
                  <li><a href="#">24 Comments</a></li>
                </ul>
              </div>
            </div>
          </div>
          <div class="item">
            <img src="assets/images/Bora Bora, French Polynesia.jfif" alt="">
            <div class="item-content">
              <div class="main-content">
                <div class="meta-category">
                  <span>Bora Bora, French Polynesia</span>
                </div>
                <a href="post-details2.jsp"><h4>Bora Bora is often called "the Pearl of the Pacific."</h4></a>
                <ul class="post-info">
                  <li><a href="#">Admin</a></li>
                  <div class="container">
      <h3>Current Date : <%= formattedDate %></h3>
     <!--  <h3>Current Date : <span id="js-date"></span></h3> -->
    </div>
                  <li><a href="#">36 Comments</a></li>
                </ul>
              </div>
            </div>
          </div>
          
            </div>
          </div>
        </div>
      </div>
    </div>
    <!-- Banner Ends Here -->

    <!-- <section class="call-to-action">
      <div class="container">
        <div class="row">
          <div class="col-lg-12">
            <div class="main-content">
              <div class="row">
                <div class="col-lg-8">
                  <span>Stand Blog HTML5 Template</span>
                  <h4>Creative HTML Template For Bloggers!</h4>
                </div>
                <div class="col-lg-4">
                  <div class="main-button">
                    <a rel="nofollow" href="https://templatemo.com/tm-551-stand-blog" target="_parent">Download Now!</a>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section> -->


    <section class="blog-posts">
      <div class="container">
        <div class="row">
          <div class="col-lg-8">
            <div class="all-blog-posts">
              <div class="row">
                <div class="col-lg-12">
                  <div class="blog-post">
                    <div class="blog-thumb">
                      <img src="assets/images/Victoria Falls, Zambia.jfif" alt="">
                    </div>
                    <div class="down-content">
                      <span>Victoria Falls, Zambia.jfif</span>
                      <a href="####"><h4>One of the largest and most majestic waterfalls in the world.</h4></a>
                      <ul class="post-info">
                        <li><a href="#">Admin</a></li>
                         <div class="container">
      <h3>Current Date : <%= formattedDate %></h3>
     <!--  <h3>Current Date (via JavaScript): <span id="js-date"></span></h3> -->
    </div>
                        <li><a href="#">12 Comments</a></li>
                      </ul>
                      <p>The "Devil's Pool," and you can even take a walk along the cliff edge for a close-up view.. <a rel="nofollow" href="####" target="_parent">Contact JavaTeam Co.</a> for more info. Thank you.</p>
                      <div class="post-options">
                        <div class="row">
                          <div class="col-6">
                            <ul class="post-tags">
                              <li><i class="fa fa-tags"></i></li>
                              <li><a href="#">Beauty</a>,</li>
                              <li><a href="#">Nature</a></li>
                            </ul>
                          </div>
                          <div class="col-6">
                            <ul class="post-share">
                              <li><i class="fa fa-share-alt"></i></li>
                              <li><a href="#">Facebook</a>,</li>
                              <li><a href="#"> Twitter</a></li>
                            </ul>
                          </div>
                        </div>
                      </div>
                    </div>
                  </div>
                </div>
                <div class="col-lg-12">
                  <div class="blog-post">
                    <div class="blog-thumb">
                      <img src="assets/images/Kyoto, Japan.jpg" alt="">
                    </div>
                    <div class="down-content">
                      <span>Kyoto, Japan</span>
                      <a href="###"><h4>Known for its serene temples, traditional wooden houses</h4></a>
                      <ul class="post-info">
                        <li><a href="#">Admin</a></li>
                      <div class="container">
      <h3>Current Date : <%= formattedDate %></h3>
     <!--  <h3>Current Date (via JavaScript): <span id="js-date"></span></h3> -->
    </div>
                        <li><a href="#">36 Comments</a></li>
                      </ul>
                      <p>Kyoto is a perfect blend of natural beauty and historical architecture. <a rel="nofollow" href="####" target="_parent">Java TeamCO</a> via Live Chat or Email. If you have any question or feedback about this template, feel free to talk to us. Also, you may check other CSS templates such as <a rel="nofollow" href="https://templatemo.com/tag/multi-page" target="_parent">multi-page</a>, <a rel="nofollow" href="https://templatemo.com/tag/resume" target="_parent">resume</a>, <a rel="nofollow" href="https://templatemo.com/tag/video" target="_parent">video</a>, etc.</p>
                      <div class="post-options">
                        <div class="row">
                          <div class="col-6">
                            <ul class="post-tags">
                              <li><i class="fa fa-tags"></i></li>
                              <li><a href="#">Best Wooden</a>,</li>
                              <li><a href="#">Arashiyama Bamboo Grove</a></li>
                            </ul>
                          </div>
                          <div class="col-6">
                            <ul class="post-share">
                              <li><i class="fa fa-share-alt"></i></li>
                              <li><a href="#">Facebook</a>,</li>
                              <li><a href="#">Twitter</a></li>
                            </ul>
                          </div>
                        </div>
                      </div>
                    </div>
                  </div>
                </div>
                <div class="col-lg-12">
                  <div class="blog-post">
                    <div class="blog-thumb">
                      <img src="assets/images/Great Barrier Reef, Australia.jfif" alt="">
                    </div>
                    <div class="down-content">
                      <span>Great Barrier Reef, Australia</span>
                      <a href="####"><h4>The Great Barrier Reef is the worlds largest coral reef system</h4></a>
                      <ul class="post-info">
                        <li><a href="#">Admin</a></li>
                        <div class="container">
      <h3>Current Date : <%= formattedDate %></h3>
   <!--    <h3>Current Date (via JavaScript): <span id="js-date"></span></h3> -->
    </div>
                        <li><a href="#">48 Comments</a></li>
                      </ul>
                      <p>Snorkeling or diving in the reef, the Whitsunday Islands, and Whitehaven Beach.</p>
                      <div class="post-options">
                        <div class="row">
                          <div class="col-6">
                            <ul class="post-tags">
                              <li><i class="fa fa-tags"></i></li>
                              <li><a href="#">HTML CSS</a>,</li>
                              <li><a href="#">Photoshop</a></li>
                            </ul>
                          </div>
                          <div class="col-6">
                            <ul class="post-share">
                              <li><i class="fa fa-share-alt"></i></li>
                              <li><a href="#">Facebook</a>,</li>
                              <li><a href="#">Twitter</a></li>
                            </ul>
                          </div>
                        </div>
                      </div>
                    </div>
                  </div>
                </div>
                <div class="col-lg-12">
                  <div class="main-button">
                    <a href="blog.html">View All Posts</a>
                  </div>
                </div>
              </div>
            </div>
          </div>
          <div class="col-lg-4">
            <div class="sidebar">
              <div class="row">
                <div class="col-lg-12">
                  <div class="sidebar-item search">
                    <form id="search_form" name="gs" method="GET" action="#">
                      <input type="text" name="q" class="searchText" placeholder="type to search..." autocomplete="on">
                    </form>
                  </div>
                </div>
                <div class="col-lg-12">
                  <div class="sidebar-item recent-posts">
                    <div class="sidebar-heading">
                      <h2>Recent Posts</h2>
                    </div>
                    <div class="content">
                      <ul>
                        <li><a href="post-details.html">
                          <h5>Vestibulum id turpis porttitor sapien facilisis scelerisque</h5>
                          <span>May 31, 2020</span>
                        </a></li>
                        <li><a href="post-details.html">
                          <h5>Suspendisse et metus nec libero ultrices varius eget in risus</h5>
                          <span>Feb 28, 2025</span>
                        </a></li>
                        <li><a href="post-details.html">
                          <h5>Swag hella echo park leggings, shaman cornhole ethical coloring</h5>
                          <span>March 14, 2025</span>
                        </a></li>
                      </ul>
                    </div>
                  </div>
                </div>
                <div class="col-lg-12">
                  <div class="sidebar-item categories">
                    <div class="sidebar-heading">
                      <h2>Categories</h2>
                    </div>
                    <div class="content">
                      <ul>
                        <li><a href="#">- Nature Lifestyle</a></li>
                        <li><a href="#">- Awesome Layouts</a></li>
                        <li><a href="#">- Creative Ideas</a></li>
                        <li><a href="#">- Responsive Templates</a></li>
                        <li><a href="#">- HTML5 / CSS3 Templates</a></li>
                        <li><a href="#">- Creative &amp; Unique</a></li>
                      </ul>
                    </div>
                  </div>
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