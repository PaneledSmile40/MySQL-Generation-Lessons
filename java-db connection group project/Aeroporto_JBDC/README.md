# !documentazione generata!
# Airport Management System (Aeroporto JDBC)

A comprehensive Java-based airport management system using JDBC for database connectivity. This system manages passengers, tickets, and baggage for an airline booking system.

## Project Structure

```
Aeroporto_JBDC/
├── src/
│   ├── App.java                    # Main application entry point
│   ├── TestApp.java               # Comprehensive test application
│   └── com/generation/
│       ├── controller/            # MVC Controllers
│       │   ├── BaggageController.java
│       │   ├── PassengerController.java
│       │   └── TicketController.java
│       ├── dao/                   # Data Access Objects
│       │   ├── BaggageDao.java
│       │   ├── GenericDao.java
│       │   ├── PassengerDao.java
│       │   └── TicketDao.java
│       ├── database/              # Database connectivity
│       │   ├── Database.java
│       │   └── IDatabase.java
│       ├── entities/              # Entity classes and factories
│       │   ├── Baggage.java
│       │   ├── Entity.java
│       │   ├── EntitiesFactory.java
│       │   ├── IFactoryEntities.java
│       │   ├── IMap.java
│       │   ├── IMappable.java
│       │   ├── Passenger.java
│       │   ├── Ticket.java
│       │   └── TicketBeta.java
│       ├── service/               # Business logic layer
│       │   ├── BaggageService.java
│       │   ├── PassengerService.java
│       │   └── TicketService.java
│       └── view/                  # Presentation layer
│           └── View.java
├── templates/                     # Template files for rendering
│   ├── Baggage.txt
│   ├── Entity.txt
│   ├── Passenger.txt
│   └── Ticket.txt
├── res/                          # Resources
│   ├── schema.drawio
│   └── script.sql               # Database schema and sample data
├── lib/                         # External libraries
└── bin/                         # Compiled classes
```

## Features

### Core Entities
- **Passengers**: Manage customer information including personal details and documents
- **Tickets**: Handle ticket bookings with fare classes, cabin classes, and pricing
- **Baggage**: Track luggage associated with tickets including weight and oversize status

### Architecture Patterns
- **MVC (Model-View-Controller)**: Clear separation of concerns
- **DAO (Data Access Object)**: Database access abstraction
- **Singleton**: Service and DAO instances
- **Factory**: Entity creation from maps
- **Template Method**: Consistent CRUD operations

### Key Features
1. **Database Integration**: Full JDBC connectivity with MySQL
2. **Template Rendering**: Dynamic content rendering using template files
3. **Error Handling**: Robust null-safe operations
4. **Type Safety**: Generic implementations for reusable code
5. **Reflection-based Mapping**: Automatic object-to-map conversion

## Database Schema

The system uses a MySQL database with the following main tables:

- `passenger`: Stores passenger information
- `ticket`: Manages ticket bookings linked to passengers
- `baggage`: Tracks luggage items linked to tickets
- `airline`: Airline company information
- `airport`: Airport details
- `gate`: Airport gate information
- `flight`: Flight schedule and details

## Setup and Installation

### Prerequisites
- Java 8 or higher
- MySQL 5.7 or higher
- MySQL JDBC Driver (included in lib/)

### Database Setup
1. Create MySQL database:
   ```sql
   CREATE DATABASE agenziaviaggi148;
   ```

2. Execute the schema script:
   ```bash
   mysql -u root -p agenziaviaggi148 < res/script.sql
   ```

### Configuration
Update database connection settings in `Database.java`:
```java
private String user = "root";
private String password = "root";
private String url = "jdbc:mysql://127.0.0.1:3306/agenziaviaggi148";
```

## Building and Running

### Compile the project:
```bash
cd Aeroporto_JBDC
javac -cp "lib/*" -d bin src/App.java src/com/generation/*/*.java
```

### Run the main application:
```bash
java -cp "bin:lib/*" App
```

### Run the test application:
```bash
java -cp "bin:lib/*" TestApp
```

## Usage Examples

### Creating a Passenger
```java
PassengerController controller = new PassengerController();
Map<String, String> passengerData = new HashMap<>();
passengerData.put("first_name", "John");
passengerData.put("last_name", "Doe");
passengerData.put("date", "1985-03-15");
passengerData.put("document_no", "P123456789");
passengerData.put("nationality", "US");
passengerData.put("email", "john.doe@email.com");
passengerData.put("phone", "+1234567890");

controller.inserisciPassenger(passengerData);
```

### Finding Baggage by Tag Code
```java
BaggageController controller = new BaggageController();
Baggage baggage = controller.findByTag_code("AZ123456");
```

### Listing All Tickets
```java
TicketController controller = new TicketController();
String allTickets = controller.list();
System.out.println(allTickets);
```

## API Reference

### Controllers
- **PassengerController**: Manages passenger CRUD operations
- **TicketController**: Handles ticket management and baggage associations
- **BaggageController**: Controls baggage operations and tracking

### Services
- **PassengerService**: Business logic for passenger operations
- **TicketService**: Ticket-related business rules and baggage associations
- **BaggageService**: Baggage management business logic

### DAOs
- **GenericDao<T>**: Base interface for all DAO operations
- **PassengerDao**: Database operations for passengers
- **TicketDao**: Database operations for tickets
- **BaggageDao**: Database operations for baggage

## Error Handling

The system includes comprehensive error handling:
- Null-safe template rendering
- Database connection error management
- Input validation for all CRUD operations
- Graceful handling of missing entities

## Contributing

1. Follow the existing code structure and patterns
2. Maintain the MVC architecture
3. Add appropriate error handling
4. Include unit tests for new features
5. Update documentation for any API changes

## License

This project is for educational purposes as part of a Java development course.

## Recent Fixes and Improvements

- ✅ Fixed typo in EntitiesFactory ("PASSANGER" → "PASSENGER")
- ✅ Removed unused variables and imports
- ✅ Corrected SQL queries with proper column names
- ✅ Added ticket_id to baggage operations
- ✅ Implemented complete controller classes
- ✅ Added null-safe template rendering
- ✅ Enhanced error handling throughout the application
- ✅ Created comprehensive test application