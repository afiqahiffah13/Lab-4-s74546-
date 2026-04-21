<%-- 
    Document   : forward
    Author     : iffah
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Form</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Your CSS -->
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div class="container">
    <h1>User Information Form</h1>

    <div class="card">
        <h2 class="form-title">Enter Your Details</h2>

        <form action="forwardInfo.jsp" method="post">

            <div class="form-group">
                <label>Name</label>
                <input type="text" name="uname" required>
            </div>

            <div class="form-group">
                <label>Email</label>
                <input type="text" name="email" required>
            </div>

            <div class="form-group">
                <label>Nationality</label>
                <select name="nationality">
                    <option>Malaysia</option>
                    <option>Indonesia</option>
                    <option>Singapore</option>
                </select>
            </div>

            <div class="form-group">
                <label>Background</label>
                <input type="text" name="background" required>
            </div>

            <div class="button-group">
                <button type="submit" class="btn btn-submit">Submit</button>
                <button type="reset" class="btn btn-cancel">Cancel</button>
            </div>

        </form>
    </div>
</div>

</body>
</html>