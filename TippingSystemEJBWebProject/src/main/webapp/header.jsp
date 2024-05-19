<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
    <header>
        <div style="margin: 0 auto; width: max-content;">
            <a href="TippingSystemServlet">
                <img src="${pageContext.request.contextPath}/images/ISprojektLoggaSysa14.png" alt="Logo" style="display: block; width: 220px; height: auto;">
            </a>
        </div>
        <nav>
            <a href="about.jsp">About</a>
            <a href="TippingSystemServlet?destination=orderHistory">Order History</a>
        </nav>
    </header>
</body>
</html>