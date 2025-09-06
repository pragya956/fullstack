// AssignPageServlet.java
import java.io.IOException;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;

@WebServlet("/assignpage")
public class AssignPageServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        MechanicDAO dao = new MechanicDAO();  // Your DB class
        List<Mechanic> mechanics = null;
        try {
            mechanics = dao.getAllMechanics();
        } catch (Exception ex) {
            Logger.getLogger(AssignPageServlet.class.getName()).log(Level.SEVERE, null, ex);
        }
        
        request.setAttribute("mechanics", mechanics);
        request.getRequestDispatcher("assign.jsp").forward(request, response);
    }
}
