<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="uz">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>500 - Server xatosi</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container-fluid d-flex justify-content-center align-items-center min-vh-100">
    <div class="text-center">
        <h1 class="display-1 text-danger">500</h1>
        <h2>Server xatosi</h2>
        <p class="text-muted">Serverda ichki xatolik yuz berdi. Iltimos keyinroq urinib ko'ring.</p>
        <a href="${pageContext.request.contextPath}/" class="btn btn-primary">Bosh Sahifaga Qaytish</a>
    </div>
</div>
</body>
</html>