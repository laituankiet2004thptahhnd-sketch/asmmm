<%-- 
    Document   : approveRequest
    Created on : Nov 7, 2025, 3:25:35 AM
    Author     : LEGION
--%>


<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="model.RequestForLeave"%>
<%@page import="model.Employee"%>

<%
    List<RequestForLeave> pending = (List<RequestForLeave>) request.getAttribute("pendingRequests");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Duyệt đơn nghỉ</title>
    <link rel="stylesheet" href="css/style.css"> <%-- nếu bạn có file CSS riêng --%>
    <style>
        body {
            font-family: "Segoe UI", Arial, sans-serif;
            background-color: #f4f7fb;
            margin: 40px;
            color: #333;
        }

        h2 {
            color: #0066cc;
            margin-bottom: 20px;
        }

        table {
            border-collapse: collapse;
            width: 100%;
            background-color: #fff;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
        }

        th, td {
            border: 1px solid #ddd;
            padding: 12px 10px;
            text-align: left;
        }

        th {
            background-color: #007bff;
            color: white;
        }

        tr:nth-child(even) {
            background-color: #f9f9f9;
        }

        button {
            padding: 6px 12px;
            border: none;
            cursor: pointer;
            border-radius: 5px;
            color: white;
            font-weight: 500;
        }

        button[name="status"][value="approved"] {
            background-color: #28a745;
        }

        button[name="status"][value="rejected"] {
            background-color: #dc3545;
        }

        a {
            display: inline-block;
            margin-top: 20px;
            text-decoration: none;
            color: #007bff;
        }

        a:hover {
            text-decoration: underline;
        }

        .no-requests {
            text-align: center;
            color: #666;
            font-style: italic;
            padding: 20px;
        }
    </style>
</head>
<body>
    <h2>Danh sách đơn nghỉ chờ duyệt</h2>

    <table>
        <tr>
            <th>ID</th>
            <th>Nhân viên</th>
            <th>Lý do</th>
            <th>Từ ngày</th>
            <th>Đến ngày</th>
            <th>Hành động</th>
        </tr>
        <%
            if (pending != null && !pending.isEmpty()) {
                for (RequestForLeave r : pending) {
        %>
        <tr>
            <td><%= r.getId() %></td>
            <td><%= r.getCreated_by() != null ? r.getCreated_by().getName() : "N/A" %></td>
            <td><%= r.getReason() %></td>
            <td><%= r.getFrom() %></td>
            <td><%= r.getTo() %></td>
            <td>
                <form action="approveRequest" method="post" style="display:inline;">
                    <input type="hidden" name="rid" value="<%= r.getId() %>">
                    <button type="submit" name="status" value="approved">✅ Duyệt</button>
                </form>
                <form action="approveRequest" method="post" style="display:inline;">
                    <input type="hidden" name="rid" value="<%= r.getId() %>">
                    <button type="submit" name="status" value="rejected">❌ Từ chối</button>
                </form>
            </td>
        </tr>
        <%
                }
            } else {
        %>
        <tr>
            <td colspan="6" class="no-requests">Không có đơn chờ duyệt.</td>
        </tr>
        <%
            }
        %>
    </table>

    <a href="home.jsp">← Quay lại trang chủ</a>
</body>
</html>

