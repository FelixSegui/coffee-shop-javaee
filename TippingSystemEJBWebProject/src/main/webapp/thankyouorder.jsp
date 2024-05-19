<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>

<link rel="stylesheet" type="text/css" href="css/footer.css">
<link rel="stylesheet" type="text/css" href="css/header.css">
<meta charset="ISO-8859-1">
<title>Coffee Order</title>
<style>

.h2 {
    text-align: center;
}

</style>
</head>
<body>
<header>
     <jsp:include page="header.jsp" />

    </header>
    <h2>Thank you for your order! Your order ${orderId} will be ready soon. </h2>
 <footer>
        <jsp:include page="footer.jsp" />
    </footer>
</body>
</html>