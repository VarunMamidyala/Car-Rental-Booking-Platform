package CarRent;

import java.io.IOException;
import java.util.List;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.EntityTransaction;
import javax.persistence.Persistence;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/adminmonitor")
public class AdminMonitor extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        
        EntityManagerFactory emf = Persistence.createEntityManagerFactory("app");
        EntityManager em = emf.createEntityManager();
        EntityTransaction et=em.getTransaction();
        
        et.begin();
        List<Car> cars = em.createQuery("SELECT c FROM Car c", Car.class).getResultList();

        List<Booking> bookings = em.createQuery("SELECT b FROM Booking b", Booking.class).getResultList();

        req.setAttribute("cars", cars);
        req.setAttribute("bookings", bookings);

        req.getRequestDispatcher("adminmonitor.jsp").forward(req, resp);
        et.commit();
    }
}
