package controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.RequestForLeave;
import dal.RequestForLeaveDBContext;
import model.Employee;
import model.iam.User;

@WebServlet("/SubmitRequestController")
public class SubmitRequestController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

           User user = (User) request.getSession().getAttribute("user");

        String reason = request.getParameter("reason");
        String fromDate = request.getParameter("fromDate");
        String toDate = request.getParameter("toDate");

        RequestForLeave r = new RequestForLeave();
        r.setReason(reason);
        r.setFrom(java.sql.Date.valueOf(fromDate));
        r.setTo(java.sql.Date.valueOf(toDate));

        // Gán người tạo đơn
        Employee e = new Employee();
        e.setId(user.getId());
        r.setCreated_by(e);

        // Gán thời gian tạo đơn
        r.setCreated_time(new java.util.Date());

        // Trạng thái ban đầu
        r.setStatus(0); // In Progress

        // Lưu vào DB
        RequestForLeaveDBContext dao = new RequestForLeaveDBContext();
        dao.insert(r);

        System.out.println("✔ Insert request success: " + reason);

        // Chuyển sang trang xem đơn
        response.sendRedirect("viewRequests.jsp");
    }
}
