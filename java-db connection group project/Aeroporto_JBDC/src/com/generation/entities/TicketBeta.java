package com.generation.entities;

public class TicketBeta extends Entity {
   
    private String ticket_no;
    private String fare_class;

    public enum CabinClass {
        FIRST("First"),
        ECONOMY("Economy"),
        BUSINESS("Business");

        private final String value;

        CabinClass(String value) {
            this.value = value;
        }

        public String getValue() {
            return value;
        }

        // Optional: method to get enum from string value
        public static CabinClass fromValue(String value) {
            for (CabinClass cabinClass : CabinClass.values()) {
                if (cabinClass.getValue().equalsIgnoreCase(value)) {
                    return cabinClass;
                }
            }
            throw new IllegalArgumentException("Unknown cabin class: " + value);
        }
    }

    private CabinClass cabin_class;
    private String seat_number;
    private Double price_amount;
    private String price_currency;
    private String status;
    private Passenger passeggero;

    public TicketBeta(Integer id, String ticket_no, String fare_class, CabinClass cabin_class, String seat_number,
                      Double price_amount, String price_currency, String status, Passenger passeggero) {
        super(id);
        this.ticket_no = ticket_no;
        this.fare_class = fare_class;
        this.cabin_class = cabin_class;
        this.seat_number = seat_number;
        this.price_amount = price_amount;
        this.price_currency = price_currency;
        this.status = status;
        this.passeggero = passeggero;
    }

    public TicketBeta() {
        super();
    }
    public String getTicket_no() {
        return ticket_no;
    }
    public void setTicket_no(String ticket_no) {
        this.ticket_no = ticket_no;
    }
    public String getFare_class() {
        return fare_class;
    }
    public void setFare_class(String fare_class) {
        this.fare_class = fare_class;
    }
    public CabinClass getCabin_class() {
        return cabin_class;
    }
    public String getCabinClassValue() {
        return cabin_class != null ? cabin_class.getValue() : null;
    }
    public void setCabin_class(CabinClass cabin_class) {
        this.cabin_class = cabin_class;
    }
    public String getSeat_number() {
        return seat_number;
    }
    public void setSeat_number(String seat_number) {
        this.seat_number = seat_number;
    }
    public Double getPrice_amount() {
        return price_amount;
    }
    public void setPrice_amount(Double price_amount) {
        this.price_amount = price_amount;
    }
    public String getPrice_currency() {
        return price_currency;
    }
    public void setPrice_currency(String price_currency) {
        this.price_currency = price_currency;
    }
    public String getStatus() {
        return status;
    }
    public void setStatus(String status) {
        this.status = status;
    }
    public Passenger getPasseggero() {
        return passeggero;
    }
    public void setPasseggero(Passenger passeggero) {
        this.passeggero = passeggero;
    }

    @Override
    public String toString() {
        return "Ticket [" + super.toString() + "] ticket_no=" + ticket_no + ", fare_class=" + fare_class + ", cabin_class=" + cabin_class
                + ", seat_number=" + seat_number + ", price_amount=" + price_amount + ", price_currency="
                + price_currency + ", status=" + status + ", passeggero=" + passeggero;
    }

}
