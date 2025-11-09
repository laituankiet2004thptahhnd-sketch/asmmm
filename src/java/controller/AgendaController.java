/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package controller;

import dal.EmployeeDBContext;
import dal.RequestForLeaveDBContext;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import model.Employee;
import model.RequestForLeave;

import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.*;

@WebServlet("/agenda")
public class AgendaController extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String fromStr = request.getParameter("from");
        String toStr = request.getParameter("to");

        try {
            if (fromStr != null && toStr != null) {
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                Date fromDate = sdf.parse(fromStr);
                Date toDate = sdf.parse(toStr);

                // Lấy danh sách nhân viên phòng (giả sử trưởng phòng ID=managerId)
                int managerId = (int) request.getSession().getAttribute("userId");
                EmployeeDBContext eDB = new EmployeeDBContext();
                List<Employee> employees = eDB.getEmployeesInManagerDepartment(managerId);

                // Lấy danh sách nghỉ phép
                RequestForLeaveDBContext rDB = new RequestForLeaveDBContext();
                Map<Integer, List<RequestForLeave>> leaveMap = rDB.getLeavesByEmployees(employees, fromDate, toDate);

                request.setAttribute("employees", employees);
                request.setAttribute("leaveMap", leaveMap);
                request.setAttribute("fromDate", fromDate);
                request.setAttribute("toDate", toDate);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.getRequestDispatcher("agenda.jsp").forward(request, response);
    }
}
