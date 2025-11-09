/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package controller;

import dal.RequestForLeaveDBContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import model.Employee;

/**
 *
 * @author LEGION
 */
@WebServlet("/ApproveRequestController")
public class ApproveRequestController extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        int status = Integer.parseInt(request.getParameter("status")); // 1 = duyệt, 2 = từ chối

        HttpSession session = request.getSession();
        Employee approver = (Employee) session.getAttribute("employee");

        RequestForLeaveDBContext db = new RequestForLeaveDBContext();
        db.updateStatus(id, status, approver.getId());

        response.sendRedirect(request.getContextPath() + "/ViewRequestsController");
    }
}
