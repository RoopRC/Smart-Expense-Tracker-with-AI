
package servlet;

import java.io.IOException;

import dao.UserDAO;
import entity.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import org.mindrot.jbcrypt.BCrypt;

@WebServlet("/set-security")
public class SetSecurityServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String question = request.getParameter("securityQuestion");
        String answer = request.getParameter("securityAnswer");

        String base = request.getContextPath();

        if (email == null || password == null ||
            question == null || answer == null ||
            email.trim().isEmpty() ||
            password.isEmpty() ||
            question.trim().isEmpty() ||
            answer.trim().isEmpty()) {

            response.sendRedirect(base + "/set-security.jsp?error=empty");
            return;
        }

        email = email.trim().toLowerCase();
        answer = answer.trim().toLowerCase();
        question = question.trim();

        User user = userDAO.getUserByEmail(email);

        if (user == null ||
            !BCrypt.checkpw(password, user.getPasswordHash())) {

            response.sendRedirect(base + "/set-security.jsp?error=invalid");
            return;
        }

        String answerHash = BCrypt.hashpw(
            answer,
            BCrypt.gensalt(12)
        );

        boolean updated = userDAO.updateSecurityDetails(
            email, question, answerHash
        );

        if (updated) {
            response.sendRedirect(base + "/set-security.jsp?success=1");
        } else {
            response.sendRedirect(base + "/set-security.jsp?error=failed");
        }
    }
}
