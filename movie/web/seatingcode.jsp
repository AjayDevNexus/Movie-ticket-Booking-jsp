<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Movie Ticket</title>
    <style>
        body {
            font-family: Arial, sans-serif;
        }
        .ticket {
            border: 2px solid #333;
            padding: 20px;
            max-width: 400px;
            margin: 0 auto;
            text-align: center;
        }
    </style>
</head>
<body>
    <div class="ticket">
        <h2>Movie Ticket</h2>
        <%
            Connection con = null;
            PreparedStatement pstmt = null;
            int totalAmount = 0;
            String thname = (String) session.getAttribute("thname");
            String time = (String) session.getAttribute("time");
            String movie = (String) session.getAttribute("movie");
            String user = (String) session.getAttribute("user");
            try {
                Class.forName("oracle.jdbc.driver.OracleDriver");
                con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "abhi");

                String[] blocks = {"A", "B", "C", "D", "E", "F", "G", "I"};

                Map<String, Integer> blockPrices = new HashMap<>();
                blockPrices.put("A", 200);
                blockPrices.put("B", 150);
                blockPrices.put("C", 150);
                blockPrices.put("D", 150);
                blockPrices.put("E", 150);
                blockPrices.put("F", 150);
                blockPrices.put("G", 150);
                blockPrices.put("H", 150);
                blockPrices.put("I", 150);

                StringBuffer selectedSeats = new StringBuffer();

                for (String block : blocks) {
                    String[] blockSeats = request.getParameterValues(block);
                    if (blockSeats != null) {
                        for (String seat : blockSeats) {
                            selectedSeats.append(seat).append(",");
                            totalAmount += blockPrices.get(block);
                        }
                    }
                }

                pstmt = con.prepareStatement("INSERT INTO movie VALUES (?, ?,?,?,?)");
                pstmt.setString(1, selectedSeats.toString());
                pstmt.setString(2, user);
                pstmt.setString(3, thname);
                pstmt.setString(4, time);
                pstmt.setString(5, movie);
                pstmt.executeUpdate();

                double taxRate = 0.1;
                double taxAmount = totalAmount * taxRate;
                double grandTotal = totalAmount + taxAmount;
                %>
                <p>Customer Name: <%= user %></p>
                <p>Seats booked: <%= selectedSeats.toString() %></p>
                <p>Total Amount: $<%= totalAmount %></p>
                <p>Tax Rate: <%= (taxRate * 100) %>%</p>
                <p>Tax Amount: $<%= taxAmount %></p>
                <p>Grand Total: $<%= grandTotal %></p>
                <p><a href="#" id="printLink">Print Ticket</a></p>
                <script>
                    document.getElementById("printLink").addEventListener("click", function() {
            window.print();
        });
                </script>
                <%
            } catch (SQLException | ClassNotFoundException e) {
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
    </div>
</body>
</html>
