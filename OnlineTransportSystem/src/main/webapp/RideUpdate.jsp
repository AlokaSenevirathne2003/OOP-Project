<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Booking</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f4f4f4;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
    }

    form {
        background-color: #ffffff;
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        width: 350px;
    }

    label {
        display: block;
        margin-bottom: 5px;
        font-weight: bold;
    }

    input[type="text"],
    input[type="email"] {
        width: 100%;
        padding: 8px;
        margin-bottom: 15px;
        border: 1px solid #ccc;
        border-radius: 5px;
    }

    input[readonly] {
        background-color: #eee;
    }

    input[type="submit"] {
        width: 100%;
        background-color: #28a745;
        color: white;
        padding: 10px;
        border: none;
        border-radius: 5px;
        cursor: pointer;
        font-size: 16px;
    }

    input[type="submit"]:hover {
        background-color: #218838;
    }
</style>
</head>
<body>
<% 
    String id = request.getParameter("id");
	String name = request.getParameter("name");
	String email = request.getParameter("email");
	String contact = request.getParameter("number");
	String pickup_location = request.getParameter("pickup_location");
	String drop_location = request.getParameter("drop_location");
%>
    <form action="UpdateServlet" method="post">
        <label for="id">ID:</label>
        <input type="text" id="id" name="id" value ="<%=id%>" readonly>

        <label for="name">Name:</label>
        <input type="text" id="name" name="name" value ="<%=name%>" required>

        <label for="contact">Contact:</label>
        <input type="text" id="number" name="number" value ="<%=contact%>" required>

        <label for="email">Email:</label>
        <input type="email" id="email" name="email" value ="<%=email%>" required>

        <label for="pickup_location">Pickup Location:</label>
        <input type="text" id="pickup_location" name="pickup_location" value ="<%=pickup_location%>" required>

        <label for="drop_location">Drop Location:</label>
        <input type="text" id="drop_location" name="drop_location" value ="<%=drop_location%>" required>

        <input type="submit" value="Submit">
    </form>
</body>
</html>
