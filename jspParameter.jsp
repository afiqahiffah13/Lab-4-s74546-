<%-- 
    Document   : jspParameter
    Author     : iffah
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Using JSP Standard Action</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    body {
        font-family: Arial;
        background-color: #f4f4f4;
    }

    h1 {
        font-size: 20px;
        border-left: 5px solid #6f42c1;
        padding-left: 12px;
        margin-bottom: 25px;
    }

    .title {
        color: #6f42c1;
        font-weight: 600;
        margin-bottom: 15px;
    }
</style>

</head>

<body>

<div class="container py-5">

    <div class="row justify-content-center">
        <div class="col-md-8">

            <h1>Using jsp:include and jsp:param to display information on JSP Page</h1>

            <div class="card shadow-sm">
                <div class="card-body">

                    <div class="title">Calling SubjectInfo.jsp Page</div>

                    <%
                        String sCode = "CSE3023";
                        String sSubject = "Web-based Application Development";
                        String sCredit = "3(2+1)";
                    %>

                    <jsp:include page="subjectInfo.jsp" flush="true">
                        <jsp:param name="code" value="<%= sCode %>" />
                        <jsp:param name="subject" value="<%= sSubject %>" />
                        <jsp:param name="credit" value="<%= sCredit %>" />
                    </jsp:include>

                </div>
            </div>

        </div>
    </div>

</div>

</body>
</html>