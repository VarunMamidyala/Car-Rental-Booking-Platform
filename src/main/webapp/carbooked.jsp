<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="CarRent.Car" %>
<%@ page import="CarRent.Booking" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Car Booking Confirmation</title>
    <style>
        body {
            font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
            background: #f4f7fb;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .confirmation-box {
            background: white;
            padding: 25px 40px;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.15);
            text-align: center;
        }
        h2 {
            color: #28a745;
            margin-bottom: 20px;
        }
        table {
            margin: 0 auto;
            border-collapse: collapse;
            width: 100%;
        }
        td {
            padding: 10px;
            border-bottom: 1px solid #ddd;
            text-align: left;
        }
        .btn {
            display: inline-block;
            margin-top: 20px;
            padding: 10px 18px;
            background: #007bff;
            color: white;
            border-radius: 5px;
            text-decoration: none;
        }
        .btn:hover {
            background: #0056b3;
        }
        .btn-home {
      display: inline-block;
      padding: 12px 25px;
      font-size: 1rem;
      background: #4a90e2;
      color: white;
      border: none;
      border-radius: 8px;
      text-decoration: none;
      transition: background 0.3s ease;
    }
    </style>
</head>
<body>

    <div class="confirmation-box">
        <h2>Car Booked Successfully!</h2>
        <%
            Car car = (Car) request.getAttribute("car");
            Booking booking = (Booking) request.getAttribute("booking");
        %>
        <table>
            <tr>
                <td><strong>Car ID:</strong></td>
                <td><%= car.getCarid() %></td>
            </tr>
            <tr>
                <td><strong>Car Name:</strong></td>
                <td><%= car.getCarname() %></td>
            </tr>
            <tr>
                <td><strong>Model:</strong></td>
                <td><%= car.getCarmodel() %></td>
            </tr>
            <tr>
                <td><strong>Booked By:</strong></td>
                <td><%= booking.getUsername() %></td>
            </tr>
            <tr>
                <td><strong>From Date:</strong></td>
                <td><%= booking.getFromdate() %></td>
            </tr>
            <tr>
                <td><strong>To Date:</strong></td>
                <td><%= booking.getTodate() %></td>
            </tr>
        </table>
        
        <a href="index.html" class="btn-home">Back to Home</a>

    </div>

</body>
</html>
