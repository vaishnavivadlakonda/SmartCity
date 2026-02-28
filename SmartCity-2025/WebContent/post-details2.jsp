<!DOCTYPE html>
<%@ page import="java.time.LocalDate" %>
<%@ page import="java.time.format.DateTimeFormatter" %>
<html lang="en">

  <head>

    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <meta name="description" content="">
    <meta name="author" content="">
    <link href="https://fonts.googleapis.com/css?family=Roboto:100,100i,300,300i,400,400i,500,500i,700,700i,900,900i&display=swap" rel="stylesheet">

    <title>Stand Blog - Post Details</title>

    <!-- Bootstrap core CSS -->
    <link href="vendor/bootstrap/css/bootstrap.min.css" rel="stylesheet">

    <!-- Additional CSS Files -->
    <link rel="stylesheet" href="assets/css/fontawesome.css">
    <link rel="stylesheet" href="assets/css/templatemo-stand-blog.css">
    <link rel="stylesheet" href="assets/css/owl.css">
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
              <li class="nav-item">
                <a class="nav-link" href="index.html">Home
                  <span class="sr-only">(current)</span>
                </a>
              </li> 
              <li class="nav-item">
                <a class="nav-link" href="about.html">About Us</a>
              </li>
              <li class="nav-item">
                <a class="nav-link" href="blog.html">Blog Entries</a>
              </li>
              <li class="nav-item active">
                <a class="nav-link" href="post-details.html">Post Details</a>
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
                <h4>BORA BORA, FRENCH POLYNESIA</h4>
              </div>
            </div>
          </div>
        </div>
      </section>
    </div>
    
    <!-- Banner Ends Here -->

    <section class="call-to-action">
      <div class="container">
        <div class="row">
          <div class="col-lg-12">
            <div class="main-content">
              <div class="row">
                <div class="col-lg-8">
                  <span>About Bora Bora</span>
                  <h4>Exploring the Historic Wonders of Bora Bora, French Polynesia</h4>
                </div>
                <div class="col-lg-4">
                  <div class="main-button">
                    <!--  <a rel="nofollow" href="https://templatemo.com/tm-551-stand-blog" target="_parent">Download Now!</a> -->
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>

    <section class="blog-posts grid-system">
      <div class="container">
        <div class="row">
          <div class="col-lg-8">
            <div class="all-blog-posts">
              <div class="row">
                <div class="col-lg-12">
                  <div class="blog-post">
                    <div class="blog-thumb">
                      <img src="assets/images/Bora Bora, French Polynesia 2.jfif" alt="Bora Bora French Polynesia">
                    </div>
                    <section class="blog-posts grid-system">
                      <div class="container">
                        <div class="row">
                          <div class="col-lg-8">
                            <div class="all-blog-posts">
                              <div class="row">
                                <div class="col-lg-12">
                                  <div class="blog-post">
                                    <div class="blog-thumb">
                                      <img src="assets/images/Bora Bora, French Polynesia 1.jfif" alt="Bora Bora Island"> 
                                    </div>
                                    <div class="down-content">
                                      <span>Travel</span>
                                      <a href="post-details.html"><h4>Exploring the Historic Wonders of Bora Bora, French Polynesia</h4></a>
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
                                        <li><a href="#">15 Comments</a></li>
                                      </ul>
                                      <p>Bora Bora is known for its stunning lagoons, overwater bungalows, and luxurious resorts. But there’s more to this paradise than its beaches. Below are some must-visit historical places:</p>
                                      <ul>
                                        <li><strong>Mt. Otemanu:</strong> The highest point on the island, an extinct volcano that offers hiking opportunities with incredible views of the island and surrounding lagoon.</li>
                                        <li><strong>The Marae Temples:</strong> Ancient Polynesian stone temples (Marae) that give visitors a glimpse into the cultural heritage of the island, often used for religious ceremonies in ancient times.</li>
                                        <li><strong>Faanui Bay:</strong> A historical site for both its beauty and its role as an ancient settlement. The bay has a rich history tied to Polynesian life and the early European settlers.</li>
                                        <li><strong>Bora Bora Lagoon:</strong> The lagoon is a cultural and historical site where locals have lived for centuries, offering insight into their lifestyle and ancient traditions.</li>
                                        <li><strong>Vaitape Village:</strong> The main town on the island, with charming French colonial-style buildings, local markets, and a historical museum showcasing the island’s culture and traditions.</li>
                                      </ul>
                                      <p>Exploring Bora Bora’s history isn’t just about its natural beauty. It’s also about uncovering the rich culture and ancient traditions that have shaped this island into the paradise it is today.</p>
                                      <div class="post-options">
                                        <div class="row">
                                          <div class="col-6">
                                            <ul class="post-tags">
                                              <li><i class="fa fa-tags"></i></li>
                                              <li><a href="#">Historic Places</a>,</li>
                                              <li><a href="#">Travel</a></li>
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
                              </div>
                            </div>
                          </div>
                        </div>
                      </div>
                    </section>

                    <div class="col-lg-12">
                      <div class="sidebar-item comments">
                        <div class="sidebar-heading">
                          <h2>4 comments</h2>
                        </div>
                        <div class="content">
                          <ul>
                            <!-- First Comment -->
                            <li>
                              <div class="author-thumb">
                                <img src="assets/images/comment-author-01.jpg" alt="">
                              </div>
                              <div class="right-content">
                                <h4>Maria L. Garcia<span>April 10, 2025</span></h4>
                                <p>Bora Bora is breathtaking! The lagoons and beaches are perfect for relaxation, but it’s the history that makes this place even more magical.</p>
                              </div>
                            </li>

                            <!-- Second Comment -->
                            <li class="replied">
                              <div class="author-thumb">
                                <img src="assets/images/comment-author-02.jpg" alt="">
                              </div>
                              <div class="right-content">
                                <h4>David S. Rivera<span>April 12, 2025</span></h4>
                                <p>The Marae Temples are an amazing historical site. They provide a deep connection to the island’s past and Polynesian culture.</p>
                              </div>
                            </li>

                            <!-- Third Comment -->
                            <li>
                              <div class="author-thumb">
                                <img src="assets/images/comment-author-03.jpg" alt="">
                              </div>
                              <div class="right-content">
                                <h4>Emily Rose<span>April 14, 2025</span></h4>
                                <p>I loved the hike to Mt. Otemanu! The views of the island and lagoon were absolutely unforgettable.</p>
                              </div>
                            </li>

                            <!-- Fourth Comment -->
                            <li class="replied">
                              <div class="author-thumb">
                                <img src="assets/images/comment-author-02.jpg" alt="">
                              </div>
                              <div class="right-content">
                                <h4>Juan P. Alvarez<span>April 16, 2025</span></h4>
                                <p>Vaitape is a charming village. It really shows the blend of French colonial influence and traditional Polynesian culture.</p>
                              </div>
                            </li>
                          </ul>
                        </div>
                      </div>
                    </div>
                    <div class="col-lg-12">
                      <div class="sidebar-item submit-comment">
                        <div class="sidebar-heading">
                          <h2>Your comment</h2>
                        </div>
                        <div class="content">
                          <form id="comment" action="#" method="post">
                            <div class="row">
                              <div class="col-md-6 col-sm-12">
                                <fieldset>
                                  <input name="name" type="text" id="name" placeholder="Your name" required="">
                                </fieldset>
                              </div>
                              <div class="col-md-6 col-sm-12">
                                <fieldset>
                                  <input name="email" type="text" id="email" placeholder="Your email" required="">
                                </fieldset>
                              </div>
                              <div class="col-md-12 col-sm-12">
                                <fieldset>
                                  <input name="subject" type="text" id="subject" placeholder="Subject">
                                </fieldset>
                              </div>
                              <div class="col-lg-12">
                                <fieldset>
                                  <textarea name="message" rows="6" id="message" placeholder="Type your comment" required=""></textarea>
                                </fieldset>
                              </div>
                              <div class="col-lg-12">
                                <fieldset>
                                  <button type="submit" id="form-submit" class="main-button">Submit</button>
                                </fieldset>
                              </div>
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

  </body>

</html>
