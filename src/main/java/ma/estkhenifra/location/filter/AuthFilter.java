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

        String path = req.getRequestURI().substring(req.getContextPath().length());
        String contextPath = req.getContextPath();
        String method = req.getMethod();

        // Allow public paths without session check (for GET requests to form)
        boolean isPublicPath = path.equals("/")
            || path.equals("/home")
            || path.startsWith("/auth/")
            || path.startsWith("/css/")
            || path.endsWith(".css")
            || path.endsWith(".js")
            || path.endsWith(".png")
            || path.endsWith(".jpg")
            || path.endsWith(".jpeg")
            || path.endsWith(".gif")
            || path.endsWith(".ico")
            || path.endsWith(".svg")
            || path.endsWith(".woff")
            || path.endsWith(".woff2")
            || path.endsWith(".ttf")
            || path.endsWith(".eot");

        // Allow GET requests to the rental form (to show prices before login)
        boolean isFormGet = "GET".equals(method) && (path.equals("/client/location") || path.startsWith("/client/location?action=form"));

        if (isPublicPath || isFormGet) {
            chain.doFilter(request, response);
            return;
        }

        // For all other paths, check session
        HttpSession session = req.getSession(false);
        Utilisateur user = (session != null) ? (Utilisateur) session.getAttribute("user") : null;

        if (user == null) {
            res.sendRedirect(contextPath + "/auth/login");
            return;
        }

        // Role-based access control
        String role = user.getRole();

        if ("CLIENT".equals(role) && path.startsWith("/supervisor/")) {
            res.sendRedirect(contextPath + "/client/dashboard");
            return;
        }

        if ("SUPERVISEUR".equals(role) && path.startsWith("/client/")) {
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