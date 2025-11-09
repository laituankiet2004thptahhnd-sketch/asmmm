<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Tạo đơn nghỉ phép</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<div class="container">
    <h2>Tạo đơn nghỉ phép</h2>
   <form action="${pageContext.request.contextPath}/SubmitRequestController" method="post">


        <label for="reason">Lý do nghỉ:</label>
        <textarea name="reason" id="reason" required></textarea>

        <label for="fromDate">Từ ngày:</label>
        <input type="date" name="fromDate" id="fromDate" required>

        <label for="toDate">Đến ngày:</label>
        <input type="date" name="toDate" id="toDate" required>

        <button type="submit">Gửi đơn</button>
    </form>

    <a href="home.jsp">← Quay lại trang chủ</a>
</div>
</body>
</html>
