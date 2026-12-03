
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

import org.mindrot.jbcrypt.BCrypt;

@WebServlet("/reset-password")
public class ResetPasswordServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String base = request.getContextPath();

        HttpSession session = request.getSession(false);

        // Check whether email was verified by Find My Account
        if (session == null ||
            session.getAttribute("resetEmail") == null) {

            response.sendRedirect(
                base + "/forgot-password.jsp?error=failed"
            );
            return;
        }

        String email =
            (String) session.getAttribute("resetEmail");

        String securityAnswer =
            request.getParameter("securityAnswer");

        String newPassword =
            request.getParameter("newPassword");

        String confirmPassword =
            request.getParameter("confirmPassword");

        // Validate fields
        if (securityAnswer == null ||
            newPassword == null ||
            confirmPassword == null ||
            securityAnswer.trim().isEmpty() ||
            newPassword.isEmpty() ||
            confirmPassword.isEmpty()) {

            response.sendRedirect(
                base + "/forgot-password.jsp?error=empty"
            );
            return;
        }

        // Check password length
        if (newPassword.length() < 8) {

            response.sendRedirect(
                base + "/forgot-password.jsp?error=password"
            );
            return;
        }

        // Check password match
        if (!newPassword.equals(confirmPassword)) {

            response.sendRedirect(
                base + "/forgot-password.jsp?error=password"
            );
            return;
        }

        // Retrieve registered user
        User user = userDAO.getUserByEmail(email);

        if (user == null ||
            user.getSecurityAnswer() == null) {

            response.sendRedirect(
                base + "/forgot-password.jsp?error=failed"
            );
            return;
        }

        // Normalize answer exactly as during registration
        securityAnswer = securityAnswer.trim().toLowerCase();

        // Verify security answer using BCrypt
        boolean answerCorrect = BCrypt.checkpw(
            securityAnswer,
            user.getSecurityAnswer()
        );

        if (!answerCorrect) {

            response.sendRedirect(
                base + "/forgot-password.jsp?error=wrong"
            );
            return;
        }

        // Hash new password
        String hashedPassword = BCrypt.hashpw(
            newPassword,
            BCrypt.gensalt(12)
        );

        // Update password in database
        boolean updated = userDAO.updatePassword(
            email,
            hashedPassword
        );

        if (updated) {

            session.invalidate();

            response.sendRedirect(
                base + "/index.jsp?reset=success"
            );

        } else {

            response.sendRedirect(
                base + "/forgot-password.jsp?error=failed"
            );
        }
    }
}
