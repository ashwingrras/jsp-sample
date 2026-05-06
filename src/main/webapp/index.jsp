<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<html>
<head>
    <title>JSP JSTL Demo</title>
</head>
<body>

<h2>${message}</h2>

<ul>
    <c:forEach var="item" items="${items}">
        <li>${item}</li>
    </c:forEach>
</ul>

<c:if test="${empty items}">
    <p>No items found</p>
</c:if>

</body>
</html>