package ma.estkhenifra.location.filter;

import ma.estkhenifra.location.model.Utilisateur;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.FilterConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebFilter("/*")
public class AuthFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        // No initialization needed
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;

        String path = req.getRequestURI();
        String contextPath = req.getContextPath();

        // Allow public paths
        if (path.equals(contextPath + "/auth/login")
                || path.equals(contextPath + "/auth/register")
                || path.equals(contextPath + "/auth/logout")
                || path.startsWith(contextPath + "/css/")
                || path.startsWith(contextPath + "/js/")
                || path.startsWith(contextPath + "/images/")
                || path.endsWith(".css")
                || path.endsWith(".js")
                || path.endsWith(".jpg")
                || path.endsWith(".png")
                || path.endsWith(".ico")) {
            chain.doFilter(request, response);
            return;
        }

        HttpSession session = req.getSession(false);
        Utilisateur user = (session != null) ? (Utilisateur) session.getAttribute("user") : null;

        if (user == null) {
            res.sendRedirect(contextPath + "/auth/login");
            return;
        }

        // Role-based access control
        String role = user.getRole();

        if ("CLIENT".equals(role) && path.startsWith(contextPath + "/supervisor/")) {
            res.sendRedirect(contextPath + "/client/dashboard");
            return;
        }

        if ("SUPERVISOR".equals(role) && path.startsWith(contextPath + "/client/")) {
            res.sendRedirect(contextPath + "/supervisor/dashboard");
            return;
        }

        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {
        // No cleanup needed
    }
}