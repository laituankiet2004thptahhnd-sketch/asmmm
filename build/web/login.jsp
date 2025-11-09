<%-- 
    Document   : login
    Created on : Oct 30, 2025, 12:24:46 PM
    Author     : LEGION
--%>

<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Đăng nhập hệ thống</title>
    <link rel="stylesheet" href="css/login.css">
</head>
<body>
    <div class="login-container">
        <h2>Đăng nhập hệ thống nghỉ phép</h2>
        <form action="login" method="post">
            <label for="roleId">Vai trò:</label>
            <select name="roleId" id="roleId" required>
                <option value="">-- Chọn vai trò --</option>
                <option value="1">Nhân viên</option>
                <option value="2">Quản lý trực tiếp</option>
                <option value="3">Quản lý phòng ban</option>
            </select>

            <label for="username">Tên đăng nhập:</label>
            <input type="text" name="username" id="username" placeholder="Nhập tên đăng nhập" required>

            <label for="password">Mật khẩu:</label>
            <input type="password" name="password" id="password" placeholder="Nhập mật khẩu" required>

            <input type="submit" value="Đăng nhập">
        </form>

        <div class="error">${error}</div>

        <div class="footer-text">
            © 2025 Hệ thống quản lý nghỉ phép
        </div>
    </div>
</body>
</html>
