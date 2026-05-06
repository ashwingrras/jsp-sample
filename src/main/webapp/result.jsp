<%@ page contentType="text/html;charset=UTF-8" %>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<html>
<body>

<h2>Form Result</h2>

Name: <c:out value="${name}" /><br/>
Email: <c:out value="${email}" /><br/>
Gender: <c:out value="${gender}" /><br/>
Country: <c:out value="${country}" /><br/>

<br/>

Skills:
<ul>
    <c:if test="${not empty skills}">
        <c:forEach var="s" items="${skills}">
            <li><c:out value="${s}" /></li>
        </c:forEach>
    </c:if>

    <c:if test="${empty skills}">
        <li>No skills selected</li>
    </c:if>
</ul>

</body>
</html>