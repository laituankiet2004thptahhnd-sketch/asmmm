/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package controller;

import dal.EmployeeDBContext;
import dal.UserDBContext;
import model.iam.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import model.Employee;


public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        // Lấy thông tin từ form
        String username = req.getParameter("username");
        String password = req.getParameter("password");

        // Kiểm tra tài khoản
        UserDBContext userDB = new UserDBContext();
        User user = userDB.get(username, password);

        if (user != null) {
            // Lấy thông tin nhân viên tương ứng với user
            EmployeeDBContext empDB = new EmployeeDBContext();
            Employee emp = empDB.getByUserId(user.getId()); // hoặc getByUser(user) tùy bạn định nghĩa

            // Tạo session và lưu cả user + employee
            HttpSession session = req.getSession(true);
            session.setAttribute("user", user);
            session.setAttribute("employee", emp);  // ✅ KHÔNG có dấu chấm trước emp
            session.setMaxInactiveInterval(30 * 60); // Giữ session 30 phút

            // Chuyển đến trang Home
            resp.sendRedirect(req.getContextPath() + "/home.jsp");
            
        } else {
            req.setAttribute("error", "Tên đăng nhập hoặc mật khẩu không đúng!");
            req.getRequestDispatcher("login.jsp").forward(req, resp);
        }

    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("login.jsp").forward(req, resp);
    }
}
