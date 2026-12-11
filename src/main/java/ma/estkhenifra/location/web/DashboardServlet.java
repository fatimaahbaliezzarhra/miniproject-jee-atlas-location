package ma.estkhenifra.location.web;
//implemented by Adam Chahid
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import ma.estkhenifra.location.dao.LocationDao;
import ma.estkhenifra.location.dao.LocationDaoImpl;
import java.io.IOException;

@WebServlet("/supervisor/dashboard")
public class DashboardServlet extends HttpServlet {
    
    private LocationDao locationDao = new LocationDaoImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Calculate the analitics
        double totalRevenue = locationDao.getTotalRevenue();
        int totalRentals = locationDao.getTotalRentals();
        double revenueToday = locationDao.getRevenueToday();

        // Send themn to the JSP
        request.setAttribute("totalRevenue", totalRevenue);
        request.setAttribute("totalRentals", totalRentals);
        request.setAttribute("revenueToday", revenueToday);

        // Forward to the dashboard page
        request.getRequestDispatcher("/WEB-INF/views/supervisor/dashboard.jsp").forward(request, response);
    }
}
