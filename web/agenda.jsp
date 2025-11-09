<%-- 
    Document   : agenda
    Created on : Nov 10, 2025, 12:02:48 AM
    Author     : LEGION
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*, model.Employee, model.RequestForLeave" %>

<%
    List<Employee> employees = (List<Employee>) request.getAttribute("employees");
    Map<Integer, List<RequestForLeave>> leaveMap = (Map<Integer, List<RequestForLeave>>) request.getAttribute("leaveMap");
    Date from = (Date) request.getAttribute("fromDate");
    Date to = (Date) request.getAttribute("toDate");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Lịch làm việc phòng ban</title>
    <link rel="stylesheet" href="css/agenda.css">
</head>
<body>
<h2>Lịch làm việc phòng ban</h2>

<form action="agenda" method="get">
    Từ ngày: <input type="date" name="from">
    Đến ngày: <input type="date" name="to">
    <button type="submit">Xem lịch</button>
</form>

<%
if (employees != null && from != null && to != null) {
    Calendar cal = Calendar.getInstance();
    cal.setTime(from);
%>

<table border="1" cellpadding="8" style="border-collapse: collapse; margin-top: 20px;">
    <tr>
        <th>Nhân viên</th>
        <%
            while (!cal.getTime().after(to)) {
        %>
            <th><%= new java.text.SimpleDateFormat("dd/MM").format(cal.getTime()) %></th>
        <%
                cal.add(Calendar.DATE, 1);
            }
            cal.setTime(from);
        %>
    </tr>

    <%
        for (Employee e : employees) {
            List<RequestForLeave> leaves = leaveMap.get(e.getId());
    %>
    <tr>
        <td><%= e.getDisplayName() %></td>
        <%
            while (!cal.getTime().after(to)) {
                boolean isLeave = false;
                if (leaves != null) {
                    for (RequestForLeave r : leaves) {
                        if (!cal.getTime().before(r.getFromDate()) && !cal.getTime().after(r.getToDate())) {
                            isLeave = true;
                            break;
                        }
                    }
                }
        %>
            <td class="<%= isLeave ? "leave" : "work" %>"></td>
        <%
                cal.add(Calendar.DATE, 1);
            }
            cal.setTime(from);
        %>
    </tr>
    <%
        }
    %>
</table>

<%
}
%>

<a href="home.jsp">← Quay lại trang chủ</a>

</body>
</html>
