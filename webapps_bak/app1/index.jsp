<%@ page contentType="text/html; charset=UTF-8" %>
<html>
<head>
    <title>Hello from Tomcat</title>
</head>
<body style="font-family: Arial; background:#f4f6f8; padding:50px">
    <h1>🎉 Hello World from Tomcat 8</h1>
    <hr>
    <p>Server time: <%= new java.util.Date() %></p>
    <p>App path: <%= request.getContextPath() %></p>
    <p>Host: <%= request.getServerName() %></p>
</body>
</html>
