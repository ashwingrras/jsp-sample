<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*" %>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<%
    request.setAttribute("name", "Ashish");
    request.setAttribute("age", 21);
    request.setAttribute("numbers", Arrays.asList(1,2,3,4,5));
    request.setAttribute("now", new java.util.Date());
%>

<html>
<body>

<h2>JSTL Demo</h2>

<!-- c:out -->
<c:out value="${name}" />
<br/>

<!-- c:set -->
<c:set var="city" value="Jaipur"/>
City: ${city}
<br/>

<!-- c:remove -->
<c:remove var="city"/>
After remove:, city :  ${city}
<br/>

<!-- c:if -->
<c:if test="${age > 18}">
    <p>Adult</p>
</c:if>

<!-- c:choose / when / otherwise -->
<c:choose>
    <c:when test="${age < 18}">
        Minor
    </c:when>
    <c:when test="${age == 21}">
        Age is 21
    </c:when>
    <c:otherwise>
        Other age
    </c:otherwise>
</c:choose>

<br/>

<!-- c:forEach -->
<ul>
<c:forEach var="num" items="${numbers}">
    <li>${num}</li>
</c:forEach>
</ul>

<!-- c:forTokens -->
<c:forTokens var="word" items="Java,JSP,JSTL" delims=",">
    ${word} |
</c:forTokens>

<br/>

<!-- c:url -->
<c:url var="myUrl" value="hello"/>
<a href="${myUrl}">Go to Hello</a>

<br/>

<!-- c:param -->
<c:url var="google" value="https://www.google.com/search">
    <c:param name="q" value="JSTL"/>
</c:url>
<a href="${google}">Search JSTL</a>

<br/>

<!-- c:redirect -->
<%-- <c:redirect url="hello"/> --%>

<hr/>

<!-- fmt tags -->

<!-- fmt:formatDate -->
Formatted Date:
<fmt:formatDate value="${now}" pattern="dd-MM-yyyy HH:mm:ss"/>
<br/>

<!-- fmt:formatNumber -->
<fmt:formatNumber value="12345.678" type="currency"/>
<br/>

<!-- fmt:setLocale -->
<fmt:setLocale value="en_US"/>

<!--  fn functions -->

<c:set var="text" value="Hello JSTL World"/>

Length: ${fn:length(text)} <br/>
Upper: ${fn:toUpperCase(text)} <br/>
Lower: ${fn:toLowerCase(text)} <br/>
Contains 'JSTL': ${fn:contains(text, 'JSTL')} <br/>
Substring: ${fn:substring(text, 0, 5)} <br/>

</body>
</html>