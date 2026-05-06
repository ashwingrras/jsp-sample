<%@ page contentType="text/html;charset=UTF-8" %>

<html>
<body>

<h2>User Form</h2>

<form action="submit" method="post">

    Name: <input type="text" name="name" /><br/><br/>

    Email: <input type="email" name="email" /><br/><br/>

    Gender:
    <input type="radio" name="gender" value="Male"/> Male
    <input type="radio" name="gender" value="Female"/> Female
    <br/><br/>

    Skills:
    <input type="checkbox" name="skills" value="Java"/> Java
    <input type="checkbox" name="skills" value="JSP"/> JSP
    <input type="checkbox" name="skills" value="Spring"/> Spring
    <br/><br/>

    Country:
    <select name="country">
        <option value="India">India</option>
        <option value="USA">USA</option>
        <option value="UK">UK</option>
    </select>
    <br/><br/>

    <input type="submit" value="Submit"/>

</form>

</body>
</html>