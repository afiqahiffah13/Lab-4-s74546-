<%-- 
    Document   : processCustomer
    Author     : iffah
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Customer Result</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body style="background-color:#f5f5f5;">

<div class="container mt-5">
    <div class="card p-4 shadow" style="max-width: 600px; margin:auto;">

<%
    // Fixed price
    final double price = 10.0;

    // Retrieve data
    String cust_no = request.getParameter("custCode");
    String cust_type = request.getParameter("custType");

    int quantity = 0;
    try {
        quantity = Integer.parseInt(request.getParameter("quantity"));
    } catch (Exception e) {
        quantity = 0;
    }

    // Business logic
    double total = 0;
    String message = "";

    if (cust_type != null && cust_type.equals("1") && quantity > 100) {
        message = "You're entitled to 10% discount";
        total = quantity * price * 0.9;
    } 
    else if (cust_type != null && cust_type.equals("2") && quantity > 100) {
        message = "You're entitled to 25% discount";
        total = quantity * price * 0.75;
    } 
    else {
        message = "You're not entitled to any discount";
        total = quantity * price;
    }

    String custTypeDisplay = (cust_type != null && cust_type.equals("1")) 
        ? "Normal Customer" 
        : "Privilege Customer";
%>

        <h4 class="text-primary mb-3">Customer Summary</h4>

        <p><strong>Customer Code:</strong> <%= cust_no %></p>
        <p><strong>Customer Type:</strong> <%= custTypeDisplay %></p>
        <p><strong>Quantity:</strong> <%= quantity %></p>
        <p><strong>Price per unit:</strong> RM <%= price %></p>

        <hr>

        <p><strong>Discount Status:</strong> <%= message %></p>
        <p><strong>Total Amount:</strong> RM <%= total %></p>

        <a href="customer.html" class="btn btn-secondary mt-3">Back</a>

    </div>
</div>

</body>
</html>
