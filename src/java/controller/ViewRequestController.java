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
import java.io.IOException;
import java.util.ArrayList;
import model.RequestForLeave;
import model.iam.User;

@WebServlet("/ViewRequestsController")
public class ViewRequestController extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

       RequestForLeaveDBContext db = new RequestForLeaveDBContext();
    // Lấy user hiện tại trong session
    User u = (User) request.getSession().getAttribute("user");

    ArrayList<RequestForLeave> list = db.getByUser(u.getId());

    request.setAttribute("requests", list);
    request.getRequestDispatcher("viewRequests.jsp").forward(request, response);
    }
}

