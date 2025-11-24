package com.generation.service;

import java.util.ArrayList;
import java.util.List;
import com.generation.dao.TicketDao;
import com.generation.entities.Baggage;
import com.generation.entities.Entity;
import com.generation.entities.Passenger;
import com.generation.entities.Ticket;

public class TicketService {

    private final TicketDao ticketDao;
    private final PassengerService passengerService;
    private static TicketService instance;

    private TicketService() {
        ticketDao = TicketDao.getInstance();
        passengerService = PassengerService.getInstance();

    }

    public static synchronized TicketService getInstance() {
        if (instance == null) {
            instance = new TicketService();
        }
        return instance;
    }

    public void save(Ticket t) {
        ticketDao.save(t);
    }

    public void update(Ticket t) {
        ticketDao.update(t);

    }

    public void delete(Integer id) {
        ticketDao.delete(id);
    }

    public List<Ticket> findAll() {
        return ticketDao.findAll();
    }

    public Ticket findById(Integer id) {
        Entity e = null;
        if (id != null && id > 0) {
            e = ticketDao.findById(id);
            if (e instanceof Ticket) {
                return (Ticket) e;
            }
        }
        return null;
    }

    public List<Passenger> findPassenger() {
        List<Passenger> passeggeriPerBiglietto = new ArrayList<>();
        List<Passenger> passengers = passengerService.findAll();
        List<Ticket> tickets = ticketDao.findAll();

        for (Ticket t : tickets) {
            for (Passenger p : passengers) {

                if (t.getPasseggero().getId() == p.getId()) {
                    passeggeriPerBiglietto.add(p);
                }
            }
        }
        return passeggeriPerBiglietto;
    }

    public List<Baggage> findBaggages(Integer id) {
        List<Baggage> baggagesPerTicket = new ArrayList<>();
        if (id != null && id > 0) {
            baggagesPerTicket = TicketDao.getInstance().findBaggagesByTicket_id(id);
        }
        return baggagesPerTicket;

    }

}
