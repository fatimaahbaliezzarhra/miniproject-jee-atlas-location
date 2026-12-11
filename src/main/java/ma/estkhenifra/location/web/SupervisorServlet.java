package ma.estkhenifra.location.web;
//implemented by Adam Chahid
import ma.estkhenifra.location.dao.LocationDao;
import ma.estkhenifra.location.dao.LocationDaoImpl;
import ma.estkhenifra.location.model.Location;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/supervisor/locations")
public class SupervisorServlet extends HttpServlet {

    private LocationDao locationDao = new LocationDaoImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");

        if (action == null || "list".equals(action)) {
            List<Location> locations = locationDao.findAll();
            request.setAttribute("locations", locations);
            request.getRequestDispatcher("/WEB-INF/views/supervisor/list_locations.jsp").forward(request, response);
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }
}
