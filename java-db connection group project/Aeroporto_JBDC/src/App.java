import com.generation.controller.TicketController;
import com.generation.entities.Baggage;
import com.generation.view.View;

public class App {
    public static void main(String[] args) throws Exception {
        View v = new View("templates");
        TicketController tk = new TicketController();
        for (Baggage b : tk.getBaggagesForTicket(5)) {
            System.out.println(v.render(b));
        }

    }
}
