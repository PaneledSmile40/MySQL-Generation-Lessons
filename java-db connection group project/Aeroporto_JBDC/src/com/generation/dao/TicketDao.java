package com.generation.dao;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Map.Entry;

import com.generation.database.Database;
import com.generation.database.IDatabase;
import com.generation.entities.Baggage;
import com.generation.entities.EntitiesFactory;
import com.generation.entities.Entity;
import com.generation.entities.Ticket;

public final class TicketDao implements GenericDao<Ticket> {

    private final IDatabase DATABASE;
    private static TicketDao instance;

    private final String INSERT = "INSERT INTO ticket (ticket_no,fare_class,cabin_class,seat_number,price_amount,price_currency,status) VALUES(?,?,?,?,?,?,?)";
    private final String READALL = "SELECT * FROM ticket";
    private final String FINDYID = "SELECT * FROM ticket WHERE ticket_id = ?";
    private final String UPDATE = "UPDATE ticket SET ticket_no = ?, fare_class = ?, cabin_class = ?, seat_number = ?, price_amount = ?, price_currency = ?, status = ? WHERE ticket_id = ?";
    private final String DELETE = "DELETE FROM ticket WHERE ticket_id = ?";
    private final String FINDBAGGAGES = "SELECT * FROM baggage WHERE ticket_id = ?";

    private TicketDao() {
        DATABASE = Database.getInstance();
    }

    public static synchronized TicketDao getInstance() {
        if (instance == null) {
            instance = new TicketDao();
        }
        return instance;
    }

    @Override
    public List<Ticket> findAll() {
        List<Ticket> tickets = new ArrayList<>();
        Map<Integer, Map<String, String>> result = DATABASE.executeDQL(READALL);
        if (!result.isEmpty()) {
            for (Entry<Integer, Map<String, String>> entry : result.entrySet()) {
                Map<String, String> row = entry.getValue();
                row.put("tipoOggetto", "ticket");
                Ticket ticket = (Ticket) EntitiesFactory.getInstance().make(row);
                tickets.add(ticket);
            }
        }
        return tickets;
    }

    @Override
    public Ticket findById(Integer id) {
        if (id != null && id > 0) {
            Entity ticket = null;
            Map<Integer, Map<String, String>> result = DATABASE.executeDQL(FINDYID, String.valueOf(id));
            if (result.size() == 1) {
                for (Entry<Integer, Map<String, String>> entry : result.entrySet()) {
                    Map<String, String> row = entry.getValue();
                    row.put("tipoOggetto", "ticket");
                    ticket = EntitiesFactory.getInstance().make(row);
                }
                return (Ticket) ticket;
            }
        }
        return null;
    }

    @Override
    public void save(Ticket entity) {
        if (entity != null) {
            DATABASE.executeUpdate(INSERT, entity.getTicket_no(),
                    entity.getFare_class(),
                    entity.getCabin_class(),
                    entity.getSeat_number(),
                    entity.getPrice_amount() + "",
                    entity.getPrice_currency(),
                    entity.getStatus());
        }
    }

    @Override
    public void update(Ticket entity) {
        if (entity != null) {
            DATABASE.executeUpdate(UPDATE, entity.getTicket_no(),
                    entity.getFare_class(),
                    entity.getCabin_class(),
                    entity.getSeat_number(),
                    entity.getPrice_amount() + "",
                    entity.getPrice_currency(),
                    entity.getStatus());
        }
    }

    @Override
    public void delete(Integer id) {
        if (id == null)
            return;
        DATABASE.executeUpdate(DELETE, String.valueOf(id));
    }

    public List<Baggage> findBaggagesByTicket_id(Integer id) {
        if (id != null && id > 0) {
            List<Baggage> baggages = new ArrayList<>();
            Map<Integer, Map<String, String>> result = DATABASE.executeDQL(FINDBAGGAGES, String.valueOf(id));
            if (!result.isEmpty()) {
                for (Entry<Integer, Map<String, String>> entry : result.entrySet()) {
                    Map<String, String> row = entry.getValue();
                    row.put("tipoOggetto", "baggage");
                    Baggage baggage = (Baggage) EntitiesFactory.getInstance().make(row);
                    baggages.add(baggage);
                }
                return baggages;
            }
        }
        return null;
    }

}
