<%@ page import="java.sql.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Styled Form</title>
<style>
  body {
    font-family: Arial, sans-serif;
    background-color: #f0f0f0;
    margin: 0;
    padding: 0;
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
  }

  form {
    background-color: #fff;
    padding: 20px;
    border-radius: 8px;
    box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
    width: 300px;
  }

  input[type="text"] {
    width: 100%;
    padding: 10px;
    margin-bottom: 15px;
    border: 1px solid #ccc;
    border-radius: 5px;
    box-sizing: border-box;
    font-size: 16px;
  }

  input[type="submit"] {
    background-color: #4CAF50;
    color: white;
    padding: 12px 20px;
    border: none;
    border-radius: 5px;
    cursor: pointer;
    font-size: 16px;
  }

  input[type="submit"]:hover {
    background-color: #45a049;
  }
</style>
</head>
<body>

<form   method="post">
  <input type="text" name="t1" placeholder="MOVIE NAME">
  <input type="text" name="t2" placeholder="POSTER">
  <input type="text" name="t3" placeholder="TRAILER">
  <input type="submit" value="Submit">
</form>

</body>

<%
Connection con = null;
PreparedStatement pstmt = null;
try {
    Class.forName("oracle.jdbc.driver.OracleDriver");
    con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "abhi");
    
    String mname = request.getParameter("t1");
    String poster = request.getParameter("t2");
    String trailer = request.getParameter("t3");
    
    if (mname == null || mname.isEmpty() || poster == null || poster.isEmpty() || trailer == null || trailer.isEmpty()) {
        out.println("Please fill in all fields.");
    } else {
        pstmt = con.prepareStatement("INSERT INTO shows VALUES (?, ?, ?)");
        pstmt.setString(1, mname);
        pstmt.setString(2, poster);
        pstmt.setString(3, trailer);
        pstmt.executeUpdate();
        out.println("Successfully added movie to your theater list.");
    }
} catch (SQLException | ClassNotFoundException e) {
    out.println("An error occurred: " + e.getMessage());
    e.printStackTrace();
} finally {
    try {
        if (pstmt != null) pstmt.close();
        if (con != null) con.close();
    } catch (SQLException e) {
        e.printStackTrace();
    }
}
%>



</html>
