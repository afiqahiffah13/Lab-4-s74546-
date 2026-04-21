<%-- 
    Document   : processCurrency
    Author     : iffah
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Conversion Result</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            font-family: Arial;
            background-color: #f4f4f4;
        }

        h2 {
            color: #6f42c1;
        }
    </style>
</head>

<body>

<div class="container py-5">

    <div class="row justify-content-center">
        <div class="col-md-6">

            <div class="card shadow-sm">
                <div class="card-body text-center">

<%!
    final double USD = 0.25;
    final double EURO = 0.21;
    final double JPY = 40;
    final double SGD = 0.32;

    private double calculateRate(String currency, int amount) {
        double currencyChange = 0.0;

        if (currency != null) {
            if (currency.equals("1")) {
                currencyChange = amount * USD;
            } else if (currency.equals("2")) {
                currencyChange = amount * EURO;
            } else if (currency.equals("3")) {
                currencyChange = amount * JPY;
            } else {
                currencyChange = amount * SGD;
            }
        }
        return currencyChange;
    }
%>

<%
    String currencyType = request.getParameter("currencyType");
    String amountRaw = request.getParameter("amount");

    int amount = 0;
    double total = 0;

    try {
        if (amountRaw != null) {
            amount = Integer.parseInt(amountRaw);
            total = calculateRate(currencyType, amount);
        }
    } catch (Exception e) {
        amount = 0;
    }

    String currencyName = "N/A";
    if ("1".equals(currencyType)) currencyName = "USD";
    else if ("2".equals(currencyType)) currencyName = "EURO";
    else if ("3".equals(currencyType)) currencyName = "JPY";
    else if ("4".equals(currencyType)) currencyName = "SGD";
%>

                    <h2 class="mb-4">Conversion Result</h2>

                    <div class="text-start">
                        <p><strong>Amount (RM):</strong> RM <%= amount %></p>
                        <p><strong>Convert to:</strong> <%= currencyName %></p>
                        <p><strong>Result:</strong> 
                            <span class="fw-bold text-success">
                                <%= String.format("%.2f", total) %>
                            </span>
                        </p>
                    </div>

                    <a href="currencyConversion.html" class="btn btn-secondary mt-3">
                        Back
                    </a>

                </div>
            </div>

        </div>
    </div>

</div>

</body>
</html>
