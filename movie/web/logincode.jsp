<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*, jakarta.servlet.http.*" %>

<%
Connection con = null;
PreparedStatement pstmt = null;
try {
    Class.forName("oracle.jdbc.driver.OracleDriver");
    con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "abhi");

    String uname = request.getParameter("user");
    String pass = request.getParameter("pass");

     session = request.getSession();

    pstmt = con.prepareStatement("select * from login where username= ? and pass= ?");
    pstmt.setString(1, uname);
    pstmt.setString(2, pass);

    ResultSet rs = pstmt.executeQuery();
    if(rs.next()) {
        session.setAttribute("user", uname);
        response.sendRedirect("movies.jsp");
    } else {
        request.getRequestDispatcher("/login.jsp").include(request, response);
        out.println("Wrong Credentials entered, Please verify");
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
