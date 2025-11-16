<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="CarRent.Car"%>
<%@page import="java.util.List"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Car List</title>
    <style>
        body {
            font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #74ebd5, #ACB6E5);
            margin: 0;
            padding: 20px;
        }
        h2 {
            text-align: center;
            color: #222;
            margin-bottom: 25px;
            font-size: 1.8rem;
        }

        /* Grid container */
        .car-container {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(220px, 1fr)); /* smaller boxes */
            gap: 18px;
            max-width: 1000px;
            margin: 0 auto;
        }

        /* Square car card */
        .car-card {
            background: #fff;
            padding: 14px;
            border-radius: 10px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.1);
            transition: transform 0.3s ease, box-shadow 0.3s ease;

            display: flex;
            flex-direction: column;
            justify-content: space-between;

            aspect-ratio: 1 / 1;  /* makes it square */
        }
        .car-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 6px 16px rgba(0,0,0,0.2);
        }

        .car-info {
            text-align: center;
            margin-bottom: 8px;
        }
        .car-info p {
            margin: 3px 0;
            font-size: 0.85rem;
            color: #333;
        }
        .car-info strong {
            color: #764ba2;
        }

        /* Form styling */
        form {
            margin-top: auto;
        }
        form label {
            display: block;
            margin: 3px 0 2px;
            font-weight: 600;
            font-size: 0.75rem;
            color: #444;
        }
        form input {
            width: 100%;
            padding: 5px;
            margin-bottom: 6px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 0.8rem;
            outline: none;
            transition: 0.2s;
        }
        form input:focus {
            border-color: #764ba2;
            box-shadow: 0 0 3px rgba(118,75,162,0.4);
        }
        form button {
            width: 100%;
            padding: 7px;
            background: #764ba2;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 0.85rem;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
        }
        form button:hover {
            background: #5a378c;
        }
    </style>
</head>
<body>
    <h2>Available Cars</h2>

    <div class="car-container">
    <%
        List<Car> carlist = (List<Car>) request.getAttribute("carlist");
        if (carlist != null && !carlist.isEmpty()) {
            for (Car c : carlist) {
    %>
        <div class="car-card">
            <div class="car-info">
                <p><strong>ID:</strong> <%= c.getCarid() %></p>
                <p><strong>Name:</strong> <%= c.getCarname() %></p>
                <p><strong>Model:</strong> <%= c.getCarmodel() %></p>
            </div>

            <form action="bookcar" method="post">
                <label>Car ID</label>
                <input type="text" name="carid" value="<%= c.getCarid() %>" readonly />

                <label>Username</label>
                <input type="text" name="username" placeholder="Enter username" required />

                <label>From</label>
                <input type="date" name="fromdate" required />

                <label>To</label>
                <input type="date" name="todate" required />

                <button type="submit">Book a car</button>
            </form>
        </div>
    <%
            }
        } else {
    %>
        <h3 style="grid-column: span 2; text-align:center; color:#333;">No cars are available right now please visit again</h3>
    <% } %>
    
    </div>

</body>
</html>
