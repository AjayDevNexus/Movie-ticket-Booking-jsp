<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<% String user = (String) session.getAttribute("user");
 %>
<!DOCTYPE html>
<html>
   <head>
    <title>AKmovies</title>
    <link rel="stylesheet" href="movies.css">
    <link rel="website icon" type="png" href="Ak.png">
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" integrity="sha384-JcKb8q3iqJ61gNV9KGb8thSsNjpSL0n8PARn9HuZOnIxN0hoP+VmmDGMN5t9UJ0Z" crossorigin="anonymous" />
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js" integrity="sha384-DfXdz2htPH0lsSSs5nCTpuj/zy4C+OGpamoFVy38MVBnE+IbbVYUew+OrCXaRkfj" crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js" integrity="sha384-9/reFTGAW83EW2RDu2S0VKaIzap3H66lZH81PoYlFhbGU+6BZp6G7niu735Sk7lN" crossorigin="anonymous"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js" integrity="sha384-B4gt1jrGC7Jh4AgTPSdUtOBvfO8shuf57BaghqFfPlYxofvL8/KUEfYiJOMMV+rV" crossorigin="anonymous"></script>
    <script src="http://ajax.googleapis.com/ajax/libs/jquery/1.7.1/jquery.min.js" type="text/javascript"></script>
</head>
    <body>
    <!--Nav-Bar-->
    <div>
        <nav class="navbar navbar-expand-lg  navbar-dark bg-dark">
            <a class="navbar-brand" href="#">
                <h1 class="nav-h">AK.</h1>
            </a>
            <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNavAltMarkup" aria-controls="navbarNavAltMarkup" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse " id="navbarNavAltMarkup">
                <div class="navbar-nav ml-auto">
                    <a class="nav-link active" href="home.html" style="color: white;">Home <span class="sr-only">(current)</span></a>
                    <a class="nav-link" href="" style="color: white;">Movies</a>
                    <a class="nav-link" href="#" style="color: white;">Recent Shows</a>
                    <a class="nav-link" href="#" style="color: white;">Gift Cards</a>
                    <a class="nav-link" href="#" style="color: white;">About Us</a>
                </div>
            </div>
        </nav>
    </div>
    <div class="wel">
        <h1 id="welcome">WELCOME <%= user %></h1>
    </div>
    <!--corousal-->
    <div id="carouselExampleIndicators" class="carousel slide" data-ride="carousel">
        <ol class="carousel-indicators">
            <li data-target="#carouselExampleIndicators" data-slide-to="0" class="active"></li>
            <li data-target="#carouselExampleIndicators" data-slide-to="1"></li>
            <li data-target="#carouselExampleIndicators" data-slide-to="2"></li>
        </ol>
        <div class="carousel-inner">
            <div class="carousel-item active">
                <a href="https://www.youtube.com/watch?v=4GPvYMKtrtI" target="_blank"><img src="https://assets-in.bmscdn.com/promotions/cms/creatives/1701500752835_webb.jpg" class="d-block w-100" alt="..."></a>
            </div>
            <div class="carousel-item">
                <img src="https://assets-in.bmscdn.com/promotions/cms/creatives/1697784852917_edsheerandesktoprevised.jpg" class="d-block w-100" alt="...">
            </div>
            <div class="carousel-item">
                <img src="https://assets-in.bmscdn.com/promotions/cms/creatives/1696847878393_comiconhyddesktop.jpg" class="d-block w-100" alt="...">
            </div>
        </div>
        <a class="carousel-control-prev" href="#carouselExampleIndicators" role="button" data-slide="prev">
            <span class="carousel-control-prev-icon" aria-hidden="true"></span>
            <span class="sr-only">Previous</span>
        </a>
        <a class="carousel-control-next" href="#carouselExampleIndicators" role="button" data-slide="next">
            <span class="carousel-control-next-icon" aria-hidden="true"></span>
            <span class="sr-only">Next</span>
        </a>
    </div>

    <div class="main-bg">
        <div class="container">
            <div class="row">
                <!--icc img-->
                <div class="icc-world-cup">
                    <img src="https://assets-in.bmscdn.com/discovery-catalog/collections/tr:w-1440,h-120:q-80/icc-cwc-banner-collection-202308220156.png" id="icc-img">
                </div>
                <h3 class="col-12">Recommended Movies</h3>
                <%
  Connection con = null;
PreparedStatement pstmt = null;
try{
Class.forName("oracle.jdbc.driver.OracleDriver");
  con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "abhi");
  pstmt = con.prepareStatement("SELECT * FROM shows");
    ResultSet rs = pstmt.executeQuery();

    while (rs.next()) {
    String mname=rs.getString(1);
    String poster=rs.getString(2);
    String trailer=rs.getString(3);
     
        
%>
                <!--Movies-->
                    <div class="col-12 col-md-5 m-4 shadow">
                        <div class="d-flex movie-card">
                            <img src="<%= poster %>" class="w-50 order-1">
                            <div class="order-2 p-3">
                                <h3><%= mname%></h3> 
                <form action="theater.jsp">
                                <input type="hidden" name="movie" value="<%= mname%>">
                                <p><span class="span-k">Rating:</span> 9.5/10 18 8.7<span class="span-k-votes">K</span> Votes</p>
                                <button class="btn btn-outline-primary mb-3 button"><a href="<%= trailer %>" style="color: white;" target="_blank">Watch Trailer
                                    <svg xmlns="http://www.w3.org/2000/svg" width="25" height="25" fill="currentColor" class="bi bi-arrow-right-short" viewBox="0 0 16 16">
                                        <path fill-rule="evenodd" d="M4 8a.5.5 0 0 1 .5-.5h5.793L8.146 5.354a.5.5 0 1 1 .708-.708l3 3a.5.5 0 0 1 0 .708l-3 3a.5.5 0 0 1-.708-.708L10.293 8.5H4.5A.5.5 0 0 1 4 8z"/>
                                    </svg>
                                </a></button>
                                <button type="submit" Class="btn btn-outline-danger button"  >book now
                                    <svg xmlns="http://www.w3.org/2000/svg" width="25" height="25" fill="currentColor" class="bi bi-arrow-right-short" viewBox="0 0 16 16">
                                        <path fill-rule="evenodd" d="M4 8a.5.5 0 0 1 .5-.5h5.793L8.146 5.354a.5.5 0 1 1 .708-.708l3 3a.5.5 0 0 1 0 .708l-3 3a.5.5 0 0 1-.708-.708L10.293 8.5H4.5A.5.5 0 0 1 4 8z"/>
                                    </svg>
                                </button>
                                     </form>
                            </div>
                        </div>
                    </div>
                        <% } %>

             
            </div>
<!--Footer-Section-->
    <div>
        <footer class="footer" style="background-color: rgb(36, 35, 35);">
            <ul class="social-icon">
                <li class="social-icon__item"><a class="social-icon__link" href="#">
                    <ion-icon name="logo-facebook"></ion-icon>
                </a></li>
                <li class="social-icon__item"><a class="social-icon__link" href="#">
                    <ion-icon name="logo-twitter"></ion-icon>
                </a></li>
                <li class="social-icon__item"><a class="social-icon__link" href="#">
                    <ion-icon name="logo-linkedin"></ion-icon>
                </a></li>
                <li class="social-icon__item"><a class="social-icon__link" href="#">
                    <ion-icon name="logo-instagram"></ion-icon>
                </a></li>
            </ul>
            <ul class="menu">
                <li class="menu__item"><a class="menu__link" href="home.html">Home</a></li>
                <li class="menu__item"><a class="menu__link" href="#">About</a></li>
                <li class="menu__item"><a class="menu__link" href="#">Services</a></li>
                <li class="menu__item"><a class="menu__link" href="#">Team</a></li>
                <li class="menu__item"><a class="menu__link" href="#">Contact</a></li>
        
            </ul>
            <p>&copy;2023 KMovies | All Rights Reserved</p>
            
        </footer>
    </div>

            <script type="module" src="https://unpkg.com/ionicons@5.5.2/dist/ionicons/ionicons.esm.js"></script>
            <script nomodule src="https://unpkg.com/ionicons@5.5.2/dist/ionicons/ionicons.js"></script>

</body>
<%
    }
catch (SQLException | ClassNotFoundException e) {
    e.printStackTrace();

}

 finally {
    try {
        if (pstmt != null) pstmt.close();
        if (con != null) con.close();
    } catch (SQLException e) {
        e.printStackTrace();
    }
}
 

%>

</html>
