<%-- 
    Document   : forwardInfo
    Author     : iffah
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Result</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Your CSS -->
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div class="container">
    <h1>Forwarded Information</h1>

    <div class="card">

        <div class="result-grid">

            <div class="result-box">
                <h3>User Details</h3>

                <%
                String name = request.getParameter("uname");
                String email = request.getParameter("email");
                String nationality = request.getParameter("nationality");
                String background = request.getParameter("background");
                %>

                <div class="result-group">
                    <label>Name:</label>
                    <p><%= name %></p>
                </div>

                <div class="result-group">
                    <label>Email:</label>
                    <p><%= email %></p>
                </div>

                <div class="result-group">
                    <label>Nationality:</label>
                    <p><%= nationality %></p>
                </div>

                <div class="result-group">
                    <label>Background:</label>
                    <p><%= background %></p>
                </div>

            </div>

        </div>

        <br>
        <a href="forward.jsp" class="btn btn-back">Back</a>

    </div>
</div>

</body>
</html>
