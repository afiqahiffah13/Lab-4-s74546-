<%-- 
    Document   : processInsuranceQuo
    Author     : iffah
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insurance Result</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Your CSS -->
<link rel="stylesheet" href="style.css">
</head>

<body>

<div class="container">
    <h1>Insurance Quotation Result</h1>

    <div class="card">

<%
String icno = request.getParameter("icno");
String name = request.getParameter("name");
String coverage = request.getParameter("coverage");
String ncdStr = request.getParameter("ncd");

double price = 0;
double ncd = 0;

try {
    price = Double.parseDouble(request.getParameter("price"));
    ncd = Double.parseDouble(ncdStr);
} catch (Exception e) {
    price = 0;
    ncd = 0;
}

// Business Logic
double rate = 0;
String coverageDisplay = "";

if ("comprehensive".equals(coverage)) {
    rate = 0.05;
    coverageDisplay = "Comprehensive";
} else {
    rate = 0.03;
    coverageDisplay = "Third Party";
}

double insurance = price * rate;
double discount = insurance * ncd;
double afterNCD = insurance - discount;
double sst = afterNCD * 0.08;
double finalAmount = afterNCD + sst;
%>

        <div class="result-grid">

            <!-- USER INFO -->
            <div class="result-box">
                <h3>User Info</h3>

                <div class="result-group">
                    <label>IC:</label>
                    <p><%= icno %></p>
                </div>

                <div class="result-group">
                    <label>Name:</label>
                    <p><%= name %></p>
                </div>

                <div class="result-group">
                    <label>Coverage:</label>
                    <p><%= coverageDisplay %></p>
                </div>
            </div>

            <!-- CALCULATION -->
            <div class="result-box">
                <h3>Calculation</h3>

                <div class="result-group">
                    <label>Vehicle Price:</label>
                    <p>RM <%= price %></p>
                </div>

                <div class="result-group">
                    <label>Insurance:</label>
                    <p>RM <%= insurance %></p>
                </div>

                <div class="result-group">
                    <label>NCD Discount:</label>
                    <p>RM <%= discount %></p>
                </div>

                <div class="result-group">
                    <label>After NCD:</label>
                    <p>RM <%= afterNCD %></p>
                </div>

                <div class="result-group">
                    <label>SST (8%):</label>
                    <p>RM <%= sst %></p>
                </div>

                <div class="result-group">
                    <label><b>Final Amount:</b></label>
                    <p><b>RM <%= finalAmount %></b></p>
                </div>

            </div>

        </div>

        <br>
        <a href="insuranceQuotation.jsp" class="btn btn-back">Back</a>

    </div>
</div>

</body>
</html>