<%@ page import="java.util.List" %>
<%@ page import="model.RequestForLeave" %>
<%@ page import="model.Employee" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>View Requests</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f8;
            margin: 0;
            padding: 20px;
        }

        h2 {
            text-align: center;
            color: #333;
        }

        table {
            width: 90%;
            margin: 20px auto;
            border-collapse: collapse;
            background: #fff;
            box-shadow: 0 0 8px rgba(0,0,0,0.1);
        }

        th, td {
            border: 1px solid #ddd;
            padding: 10px 15px;
            text-align: center;
        }

        th {
            background-color: #007bff;
            color: white;
        }

        tr:hover {
            background-color: #f1f1f1;
        }

        .status-inprogress {
            color: #007bff;
            font-weight: bold;
        }

        .status-approved {
            color: green;
            font-weight: bold;
        }

        .status-rejected {
            color: red;
            font-weight: bold;
        }

        a {
            color: #007bff;
            text-decoration: none;
        }

        a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

<h2>Leave Requests List</h2>

<%
    List<RequestForLeave> requests = (List<RequestForLeave>) request.getAttribute("requests");
    if (requests == null || requests.isEmpty()) {
%>
    <p style="text-align:center;">No requests found.</p>
<%
    } else {
%>
<table>
    <thead>
        <tr>
            <th>Title</th>
            <th>From</th>
            <th>To</th>
            <th>Created By</th>
            <th>Status</th>
            <th>Processed By</th>
        </tr>
    </thead>
    <tbody>
    <%
        for (RequestForLeave r : requests) {
            String statusClass = "";
            String statusText = "";

            switch (r.getStatus()) {
                case 1:
                    statusClass = "status-inprogress";
                    statusText = "Inprogress";
                    break;
                case 2:
                    statusClass = "status-approved";
                    statusText = "Approved";
                    break;
                case 3:
                    statusClass = "status-rejected";
                    statusText = "Rejected";
                    break;
            }

            String processedBy = (r.getProcessed_by() != null)
                    ? r.getProcessed_by().getName()
                    : "";
    %>
        <tr>
            <td><a href="requestDetail?id=<%=r.getId()%>"><%=r.getReason()%></a></td>
            <td><%=r.getFrom()%></td>
            <td><%=r.getTo()%></td>
            <td><%=r.getCreated_by().getName()%></td>
            <td class="<%=statusClass%>"><%=statusText%></td>
            <td><%=processedBy%></td>
        </tr>
    <%
        }
    %>
    </tbody>
</table>
<%
    }
%>

</body>
</html>
