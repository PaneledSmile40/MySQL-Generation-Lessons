package com.generation.controller;

import java.util.List;
import java.util.Map;

import com.generation.entities.Baggage;
import com.generation.entities.EntitiesFactory;
import com.generation.entities.Entity;
import com.generation.entities.Passenger;
import com.generation.entities.Ticket;
import com.generation.service.TicketService;
import com.generation.view.View;

public class TicketController {
    private final TicketService ticketService;
    private final View view;

    public TicketController() {
        ticketService = TicketService.getInstance();
        view = new View("templates");
    }

    // List all tickets
    public String list() {
        String ticketsList = new String();
        for (Ticket t : ticketService.findAll()) {
            ticketsList += view.render(t) + "\n";
        }
        return ticketsList;
    }

    public void inserisciTicket(Map<String, String> map) {
        map.put("tipoOggetto", "TICKET");
        Entity t = EntitiesFactory.getInstance().make(map);
        if (t instanceof Ticket ticket) {
            ticketService.save(ticket);
        }
    }

    public void aggiornaTicket(Ticket t) {
        ticketService.save(t);
    }

    public void aggiornaTicket(Map<String, String> map) {
        map.put("tipoOggetto", "TICKET");
        Entity e = EntitiesFactory.getInstance().make(map);
        if (e instanceof Ticket t) {
            ticketService.save(t);
        }
    }

    public void eliminaTicket(Integer id) {
        ticketService.delete(id);
    }

    public String findById(Integer id) {
        Ticket t = ticketService.findById(id);
        if (t != null) {
            return view.render(t);
        }
        return "Ticket not found with ID: " + id;
    }

    public Ticket findTicketById(Integer id) {
        return ticketService.findById(id);
    }

    public String findPassengersForTickets() {
        String passengersList = new String();
        for (Passenger p : ticketService.findPassenger()) {
            passengersList += view.render(p) + "\n";
        }
        return passengersList;
    }

    public String findBaggagesForTicket(Integer ticketId) {
        String baggagesList = new String();
        List<Baggage> baggages = ticketService.findBaggages(ticketId);
        for (Baggage b : baggages) {
            baggagesList += view.render(b) + "\n";
        }
        return baggagesList;
    }

    public List<Baggage> getBaggagesForTicket(Integer ticketId) {
        return ticketService.findBaggages(ticketId);
    }
}
