<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<head>
    <title>AKmovies</title>
    <link rel="website icon" type="png" href="Ak.png">
    <link rel="stylesheet" href="login.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.5.3/dist/css/bootstrap.min.css" integrity="sha384-TX8t27EcRE3e/ihU7zmQxVncDAy5uIKz4rEkgIXeMed4M0jlfIDPvg6uqKI2xXr2" crossorigin="anonymous">
    <script src="http://ajax.googleapis.com/ajax/libs/jquery/1.7.1/jquery.min.js" type="text/javascript"></script>
</head>
<body>
    <div class="login-main-con d-flex flex-column justify-content-center">
        <div class="d-flex flex-row justify-content-center">
                <div id="login-card" class="login-card">
                    <center>
                        <h1>Login to <span id="span-k">AK</span>movies</h1>
                        <form id="form1" action="logincode.jsp">
                            <table>
                                <tr>
                                    <th>Enter Your User-Id : </th>
                                    <td>
                                        <input type="text" id="uname" name="user" required>
                                    </td>
                                </tr>
                                <tr>
                                    <th>Enter Your Password : </th>
                                    <td>
                                        <input type="password" id="upass" name="pass"  required>
                                    </td>
                                </tr>
                            </table>
                            <input type="checkbox" id="ch" required><span id="TandC">Accept <a href="#">Terms and conditions.</a></span><br>
                            <input type="submit" class="login-button" value="Login">
                            <p id="results"></p>
                        </form>
                        
                    </center>
                </div>
        </div>
    </div>
    
</body>
</html>