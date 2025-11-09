<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.iam.User" %>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Trang chủ</title>
        <link rel="stylesheet" href="css/home.css">
    </head>
    <body>
        <% String success = request.getParameter("success");
   if ("1".equals(success)) { %>
        <div style="color: green; font-weight: bold; margin: 10px;">
            ✅ Gửi đơn nghỉ thành công!
        </div>
        <% } %>

        <div class="container">
            <h1>Xin chào, 
                <% 
                    User user = (User) session.getAttribute("user");
                    if (user != null) { 
                        out.print(user.getDisplayname());
                    } else {
                        response.sendRedirect("login.jsp");
                    }
                %>!
            </h1>
            <p><strong>Vai trò:</strong></p>

            <div class="menu">
                <form action="createRequest.jsp" method="get">
                    <button type="submit">✏️ Tạo đơn nghỉ</button>
                </form>

                <form action="viewRequests.jsp" method="get">
                    <button type="submit">📄 Xem đơn của tôi</button>
                </form>

                <% 
                    String role = user.getDisplayname().toLowerCase();
                    if (role.contains("manager") || role.contains("division leader")) {
                %>
                <form action="approveRequests.jsp" method="get">
                    <button type="submit">✅ Duyệt đơn</button>
                </form>
                <% } %>

                <form action="logout" method="post">
                    <button type="submit">🚪 Đăng xuất</button>
                </form>
            </div>
        </div>
        <script>
            const msg = document.querySelector('.success-message');
            if (msg) {
                setTimeout(() => msg.style.display = 'none', 3000);
            }
        </script>

    </body>
</html>
