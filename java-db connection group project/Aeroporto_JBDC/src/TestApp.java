import com.generation.controller.BaggageController;
import com.generation.controller.PassengerController;
import com.generation.controller.TicketController;
import com.generation.entities.Baggage;
import java.util.HashMap;
import java.util.Map;

public class TestApp {
    public static void main(String[] args) {
        System.out.println("=== Airport Management System Test ===\n");
        
        // Initialize controllers
        PassengerController passengerController = new PassengerController();
        TicketController ticketController = new TicketController();
        BaggageController baggageController = new BaggageController();
        
        try {
            // Test 1: List all passengers
            System.out.println("1. LISTING ALL PASSENGERS:");
            System.out.println("==========================");
            String passengers = passengerController.list();
            System.out.println(passengers.isEmpty() ? "No passengers found." : passengers);
            
            // Test 2: List all tickets
            System.out.println("\n2. LISTING ALL TICKETS:");
            System.out.println("=======================");
            String tickets = ticketController.list();
            System.out.println(tickets.isEmpty() ? "No tickets found." : tickets);
            
            // Test 3: List all baggage
            System.out.println("\n3. LISTING ALL BAGGAGE:");
            System.out.println("=======================");
            String baggage = baggageController.list();
            System.out.println(baggage.isEmpty() ? "No baggage found." : baggage);
            
            // Test 4: Create a new passenger using map
            System.out.println("\n4. CREATING NEW PASSENGER:");
            System.out.println("===========================");
            Map<String, String> passengerData = new HashMap<>();
            passengerData.put("first_name", "John");
            passengerData.put("last_name", "Doe");
            passengerData.put("date", "1985-03-15");
            passengerData.put("document_no", "P123456789");
            passengerData.put("nationality", "US");
            passengerData.put("email", "john.doe@email.com");
            passengerData.put("phone", "+1234567890");
            
            passengerController.inserisciPassenger(passengerData);
            System.out.println("New passenger created successfully!");
            
            // Test 5: Create a new baggage using direct object
            System.out.println("\n5. CREATING NEW BAGGAGE:");
            System.out.println("========================");
            Baggage newBaggage = new Baggage(null, "AZ123456", 23.5, false, "1");
            baggageController.aggiornaBaggage(newBaggage);
            System.out.println("New baggage created successfully!");
            
            // Test 6: Find baggage by tag code
            System.out.println("\n6. FINDING BAGGAGE BY TAG CODE:");
            System.out.println("================================");
            Baggage foundBaggage = baggageController.findByTag_code("AZ123456");
            if (foundBaggage != null) {
                System.out.println("Found baggage: " + foundBaggage.toString());
            } else {
                System.out.println("Baggage not found.");
            }
            
            // Test 7: Find baggage for a specific ticket
            System.out.println("\n7. FINDING BAGGAGE FOR TICKET ID 5:");
            System.out.println("====================================");
            String ticketBaggage = ticketController.findBaggagesForTicket(5);
            System.out.println(ticketBaggage.isEmpty() ? "No baggage found for this ticket." : ticketBaggage);
            
        } catch (Exception e) {
            System.err.println("Error occurred during testing: " + e.getMessage());
            e.printStackTrace();
        }
        
        System.out.println("\n=== Test completed ===");
    }
}