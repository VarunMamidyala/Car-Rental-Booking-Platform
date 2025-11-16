<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="CarRent.Car" %>
<%@ page import="CarRent.Booking" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Monitor</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: #fff;
            padding: 20px;
        }
        h1 { text-align: center; }
        table {
            width: 100%;
            margin: 20px 0;
            border-collapse: collapse;
            background: rgba(255,255,255,0.1);
        }
        table th, table td {
            padding: 12px;
            text-align: center;
            border: 1px solid rgba(255,255,255,0.3);
        }
        table th {
            background: rgba(0,0,0,0.4);
        }
        .btn {
            padding: 6px 12px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-weight: bold;
        }
        .btn-cancel { background: #e74c3c; color: white; }
        .btn-available { background: #2ecc71; color: white; }
    </style>
</head>
<body>
    <h1>Admin Monitoring Panel</h1>

    <!-- Registered Cars -->
    <h2>Registered Cars</h2>
    <table>
        <tr>
            <th>Car ID</th>
            <th>Name</th>
            <th>Model</th>
            <th>Number</th>
            <th>Owner</th>
            <th>Status</th>
        </tr>
        <%
            List<Car> cars = (List<Car>) request.getAttribute("cars");
            for(Car c : cars) {
        %>
        <tr>
            <td><%= c.getCarid() %></td>
            <td><%= c.getCarname() %></td>
            <td><%= c.getCarmodel() %></td>
            <td><%= c.getCarnumber() %></td>
            <td><%= c.getOwnername() %></td>
            <td><%= c.getStatus() %></td>
        </tr>
        <% } %>
    </table>

    <!-- Bookings -->
    <h2>Bookings</h2>
    <table>
        <tr>
            <th>Booking ID</th>
            <th>Car ID</th>
            <th>Username</th>
            <th>From Date</th>
            <th>To Date</th>
            <th>Action</th>
        </tr>
        <%
            List<Booking> bookings = (List<Booking>) request.getAttribute("bookings");
            for(Booking b : bookings) {
        %>
        <tr>
            <td><%= b.getBid() %></td>
            <td><%= b.getCid() %></td>
            <td><%= b.getUsername() %></td>
            <td><%= b.getFromdate() %></td>
            <td><%= b.getTodate() %></td>
            <td>
                <form action="cancelbooking" method="post" style="display:inline;">
                    <input type="hidden" name="bookingid" value="<%= b.getBid() %>">
                    <input type="hidden" name="carid" value="<%= b.getCid() %>">
                    <button type="submit" class="btn btn-cancel">Cancel Booking</button>
                </form>
            </td>
        </tr>
        <% } %>
    </table>
</body>
</html>
