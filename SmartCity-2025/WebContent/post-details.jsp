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
                <h4>JAMMU AND KASHMIR</h4>
               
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
                  <span>About Kashmir</span>
                  <h4>Details of a Jammu Kashmir</h4>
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
                      <img src="assets/images/kashmir 2.jpg" alt="">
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
                 <img src="assets/images/kashmir photo.jfif" alt="Jammu and Kashmir"> 
                </div>
                <div class="down-content">
                  <span>Travel</span>
                  <a href="post-details.html"><h4>Exploring the Historic Wonders of Jammu & Kashmir</h4></a>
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
                  <p>Jammu & Kashmir is a region full of history, culture, and stunning natural beauty. From its ancient temples to magnificent mosques, here are some historic spots to visit:</p>
                  <ul>
                    <li><strong>Vaishno Devi Temple:</strong> One of the most revered shrines, located in Katra. The temple attracts millions of pilgrims every year.</li>
                    <li><strong>Shankaracharya Temple:</strong> An ancient Hindu temple in Srinagar offering panoramic views of the city.</li>
                    <li><strong>Hazratbal Shrine:</strong> A prominent mosque in Srinagar, home to a relic of the Prophet Muhammad (PBUH).</li>
                    <li><strong>Churches of Jammu & Kashmir:</strong> The region has several historic churches, including the All Saints Church in Srinagar.</li>
                    <li><strong>Dal Lake:</strong> Famous for its houseboats and scenic beauty, a must-visit for any traveler.</li>
                  </ul>
                  <p>Whether you are seeking peace in a serene temple, exploring mosques of rich Islamic history, or staying in the charming hotels of the region, Jammu & Kashmir offers something for everyone. Here are some recommended hotels:</p>
                  <ul>
                    <li><strong>Houseboats on Dal Lake:</strong> Experience staying on a traditional houseboat in Srinagar.</li>
                    <li><strong>The Khyber Himalayan Resort & Spa:</strong> Luxury in Gulmarg offering an unforgettable stay amidst snow-capped mountains.</li>
                    <li><strong>Hotel Grand Mumtaz:</strong> A popular option for travelers in Pahalgam, offering modern amenities.</li>
                  </ul>
                  <p>For more information on local customs, culture, and the beauty of the region, make sure to visit the historic landmarks, and explore the vibrant markets of Srinagar!</p>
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
            <p>The city truly comes alive at night, with its vibrant cultural scene. The street performances, the aroma of freshly baked pastries from local cafés, and the buzzing atmosphere at every corner make it a must-visit for anyone seeking an authentic cultural experience.</p>
          </div>
        </li>

        <!-- Second Comment -->
        <li class="replied">
          <div class="author-thumb">
            <img src="assets/images/comment-author-02.jpg" alt="">
          </div>
          <div class="right-content">
            <h4>David S. Rivera<span>April 12, 2025</span></h4>
            <p>The historical landmarks scattered across the city tell a beautiful story of the past. The old town is filled with cobblestone streets that lead to hidden gems like art galleries, traditional markets, and intimate cafés. It’s like stepping back in time while enjoying modern-day comforts.</p>
          </div>
        </li>

        <!-- Third Comment -->
        <li>
          <div class="author-thumb">
            <img src="assets/images/comment-author-03.jpg" alt="">
          </div>
          <div class="right-content">
            <h4>Emily Rose<span>April 14, 2025</span></h4>
            <p>What I love most about this city is its perfect blend of old and new. The architecture here is a testament to centuries of history, while the people bring an energy that keeps evolving. Every visit feels like discovering something new, whether it’s a hidden park or a local artist’s pop-up gallery.</p>
          </div>
        </li>

        <!-- Fourth Comment -->
        <li class="replied">
          <div class="author-thumb">
            <img src="assets/images/comment-author-02.jpg" alt="">
          </div>
          <div class="right-content">
            <h4>Juan P. Alvarez<span>April 16, 2025</span></h4>
            <p>The beauty of this place lies not only in its architectural marvels, but in the spirit of its people. There is a deep-rooted cultural pride in every festival, in every dish served, and in every song sung in the streets. It’s a city that invites you to become part of its rhythm, even if just for a while.</p>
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
