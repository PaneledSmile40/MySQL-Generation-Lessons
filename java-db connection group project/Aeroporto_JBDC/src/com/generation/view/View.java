package com.generation.view;

import java.io.File;
import java.util.Scanner;
import com.generation.entities.Baggage;
import com.generation.entities.Entity;
import com.generation.entities.Passenger;
import com.generation.entities.Ticket;

public class View {

    private String percorsoTemplate;

    public View(String percorsoTemplate) {
        this.percorsoTemplate = percorsoTemplate;
    }

    public String getPercorsoTemplate() {
        return percorsoTemplate;
    }

    public void setPercorsoTemplate(String percorsoTemplate) {
        this.percorsoTemplate = percorsoTemplate;
    }

    public String loadTemplate(String nomeTemplate) {
        String templateCaricato = "";
        String percorsoTemplateCompleto = percorsoTemplate + "/" + nomeTemplate;
        try (Scanner scanner = new Scanner(new File(percorsoTemplateCompleto))) {

            while (scanner.hasNextLine()) {
                templateCaricato += scanner.nextLine() + "\n";
            }

            if (templateCaricato.length() > 0) {
                templateCaricato = templateCaricato.substring(0, templateCaricato.length() - 1);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return templateCaricato;
    }

    public String render(Entity e) {
        String template = loadTemplate("Entity.txt");
        template = template.replace("[ID]", String.valueOf(e.getId()));

        if (e instanceof Passenger p) {
            template += renderPassenger(p) + "\n--------------------------------------";

        } else if (e instanceof Baggage b) {
            template += renderBaggage(b) + "\n--------------------------------------";

        } else if (e instanceof Ticket t) {
            template += renderTicket(t) + "\n--------------------------------------";
        }
        return template;
    }

    public String renderPassenger(Entity passenger) {
        String template = loadTemplate("Passenger.txt");
        if (passenger instanceof Passenger p) {
            template = template.replace("[NAME]", p.getFirst_name() != null ? p.getFirst_name() : "N/A")
                    .replace("[LAST_NAME]", p.getLast_name() != null ? p.getLast_name() : "N/A")
                    .replace("[DOB]", p.getDate() != null ? String.valueOf(p.getDate()) : "N/A")
                    .replace("[DOCUMENT]", p.getDocument_no() != null ? p.getDocument_no() : "N/A")
                    .replace("[NATIONALITY]", p.getNationality() != null ? p.getNationality() : "N/A")
                    .replace("[PHONE]", p.getPhone() != null ? p.getPhone() : "N/A");
        }
        return template;
    }

    public String renderBaggage(Entity baggage) {
        String template = loadTemplate("Baggage.txt");
        if (baggage instanceof Baggage b) {
            template = template
                    .replace("[TICKET_ID]", b.getTicket_id() != null ? String.valueOf(b.getTicket_id()) : "N/A")
                    .replace("[TAG_CODE]", b.getTag_code() != null ? b.getTag_code() : "N/A")
                    .replace("[WEIGHT]", b.getWeight_kg() != null ? String.valueOf(b.getWeight_kg()) : "N/A")
                    .replace("[OVERSIZE]", String.valueOf(b.isIs_oversize() ? "Yes" : "No"));
        }
        return template;
    }

    public String renderTicket(Entity ticket) {
        String template = loadTemplate("Ticket.txt");
        if (ticket instanceof Ticket t) {
            template = template.replace("[TICKET_NO]", t.getTicket_no() != null ? t.getTicket_no() : "N/A")
                    .replace("[PASSENGER_ID]",
                            t.getPasseggero() != null ? String.valueOf(t.getPasseggero().getId()) : "N/A")
                    .replace("[FARE]", t.getFare_class() != null ? t.getFare_class() : "N/A")
                    .replace("[CABIN]", t.getCabin_class() != null ? t.getCabin_class() : "N/A")
                    .replace("[SEAT_NO]", t.getSeat_number() != null ? t.getSeat_number() : "N/A")
                    .replace("[CURRENCY]", t.getPrice_currency() != null ? t.getPrice_currency() : "N/A")
                    .replace("[PRICE]", t.getPrice_amount() != null ? String.valueOf(t.getPrice_amount()) : "N/A")
                    .replace("[STATUS]", t.getStatus() != null ? t.getStatus() : "N/A");
        }
        return template;
    }
}
