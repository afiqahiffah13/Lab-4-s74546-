<%-- 
    Document   : insuranceQuotation
    Author     : iffah
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insurance Quotation</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Your CSS -->
<link rel="stylesheet" href="style.css">
</head>

<body>

<div class="container">
    <h1>Insurance Quotation System</h1>

    <div class="card">
        <h2 class="form-title">Enter Insurance Details</h2>

        <form action="processInsuranceQuo.jsp" method="post">

            <!-- IC -->
            <div class="form-group">
                <label>IC Number</label>
                <input type="text" name="icno" required pattern="[0-9]{12}" placeholder="e.g. 010203101234">
            </div>

            <!-- Name -->
            <div class="form-group">
                <label>Name</label>
                <input type="text" name="name" required>
            </div>

            <!-- Coverage -->
            <div class="form-group">
                <label>Coverage Type</label>
                <select name="coverage" required>
                    <option value="">-- Select Coverage --</option>
                    <option value="comprehensive">Comprehensive</option>
                    <option value="thirdparty">Third Party</option>
                </select>
            </div>

            <!-- Price -->
            <div class="form-group">
                <label>Vehicle Price (RM)</label>
                <input type="number" name="price" required min="0" step="0.01">
            </div>

            <!-- NCD -->
            <div class="form-group">
                <label>NCD (%)</label>
                <input type="number" name="ncd" required min="0" max="1" step="0.01" placeholder="e.g. 0.25">
            </div>

            <div class="button-group">
                <button type="submit" class="btn btn-submit">Calculate</button>
                <button type="reset" class="btn btn-cancel">Reset</button>
            </div>

        </form>
    </div>
</div>

</body>
</html>
