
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

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");

        String securityQuestion =
                request.getParameter("securityQuestion");

        String securityAnswer =
                request.getParameter("securityAnswer");

        // 1. Validate empty fields
        if (fullName == null || email == null ||
            password == null || confirmPassword == null ||
            securityQuestion == null || securityAnswer == null ||
            fullName.trim().isEmpty() ||
            email.trim().isEmpty() ||
            password.isEmpty() ||
            confirmPassword.isEmpty() ||
            securityQuestion.trim().isEmpty() ||
            securityAnswer.trim().isEmpty()) {

            response.sendRedirect("register.jsp?error=empty");
            return;
        }

        // 2. Clean input
        fullName = fullName.trim();
        email = email.trim().toLowerCase();
        securityQuestion = securityQuestion.trim();

        // Normalize answer so case and outer spaces don't matter
        securityAnswer = securityAnswer.trim().toLowerCase();

        // 3. Check password match
        if (!password.equals(confirmPassword)) {
            response.sendRedirect("register.jsp?error=password");
            return;
        }

        // 4. Check password length
        if (password.length() < 8) {
            response.sendRedirect("register.jsp?error=weak");
            return;
        }

        // 5. Check security answer length
        if (securityAnswer.length() < 2) {
            response.sendRedirect("register.jsp?error=answer");
            return;
        }

        // 6. Check duplicate email
        if (userDAO.emailExists(email)) {
            response.sendRedirect("register.jsp?error=exists");
            return;
        }

        // 7. Hash password
        String hashedPassword = BCrypt.hashpw(
                password,
                BCrypt.gensalt(12)
        );

        // 8. Hash security answer
        String hashedAnswer = BCrypt.hashpw(
                securityAnswer,
                BCrypt.gensalt(12)
        );

        // 9. Create user
        User user = new User();

        user.setFullName(fullName);
        user.setEmail(email);
        user.setPasswordHash(hashedPassword);

        user.setSecurityQuestion(securityQuestion);
        user.setSecurityAnswer(hashedAnswer);

        // 10. Save user using Hibernate
        boolean saved = userDAO.saveUser(user);

        // 11. Redirect
        if (saved) {
            response.sendRedirect("index.jsp?registered=success");
        } else {
            response.sendRedirect("register.jsp?error=failed");
        }
    }
}
