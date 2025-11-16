package CarRent;

import java.io.IOException;
import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.EntityTransaction;
import javax.persistence.Persistence;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/cancelbooking")
public class CancelBooking extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int bookingId = Integer.parseInt(req.getParameter("bookingid"));
        int carId = Integer.parseInt(req.getParameter("carid"));

        EntityManagerFactory emf = Persistence.createEntityManagerFactory("app");
        EntityManager em = emf.createEntityManager();
        EntityTransaction et = em.getTransaction();

        et.begin();
 
        Booking booking = em.find(Booking.class, bookingId);
        if (booking != null) {
            em.remove(booking);
        }
        Car car = em.find(Car.class, carId);
        if (car != null) {
            car.setStatus("available");
            em.merge(car);
        }
        et.commit();

        resp.sendRedirect("adminmonitor");
    }
}
