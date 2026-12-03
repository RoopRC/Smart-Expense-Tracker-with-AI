
package servlet;

import java.io.IOException;

import dao.UserDAO;
import entity.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/forgot-password")
public class ForgotPasswordServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String email = request.getParameter("email");

        if (email == null || email.trim().isEmpty()) {
            response.sendRedirect(
                request.getContextPath()
                + "/forgot-password.jsp?error=empty"
            );
            return;
        }

        email = email.trim().toLowerCase();

        // Find account using email
        User user = userDAO.getUserByEmail(email);

        // Check account and security details
        if (user == null ||
            user.getSecurityQuestion() == null ||
            user.getSecurityQuestion().trim().isEmpty() ||
            user.getSecurityAnswer() == null ||
            user.getSecurityAnswer().trim().isEmpty()) {

            response.sendRedirect(
                request.getContextPath()
                + "/forgot-password.jsp?error=failed"
            );
            return;
        }

        // Store email in session for password reset
        HttpSession session = request.getSession();

        session.removeAttribute("resetEmail");
        session.removeAttribute("resetAuthorized");

        session.setAttribute("resetEmail", email);

        // Send security question to JSP
        request.setAttribute(
            "securityQuestion",
            user.getSecurityQuestion()
        );

        request.setAttribute("email", email);

        // Display question on the SAME forgot-password.jsp
        request.getRequestDispatcher(
            "/forgot-password.jsp"
        ).forward(request, response);
    }
}
