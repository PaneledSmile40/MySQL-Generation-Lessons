package com.generation.dao;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Map.Entry;
import com.generation.database.Database;
import com.generation.database.IDatabase;
import com.generation.entities.EntitiesFactory;
import com.generation.entities.Entity;
import com.generation.entities.Passenger;

public final class PassengerDao implements GenericDao<Passenger> {

    private final IDatabase DATABASE;
    private static PassengerDao instance;

    private final String INSERT = "INSERT INTO passenger (first_name,last_name,dob,document_no,nationality,email,phone) VALUES(?,?,?,?,?,?,?)";
    private final String READALL = "SELECT * FROM passenger";
    private final String FINDYID = "SELECT * FROM passenger WHERE passenger_id = ?";
    private final String UPDATE = "UPDATE passenger SET first_name = ?, last_name = ?, dob = ?, document_no = ?, nationality = ?, email = ?, phone = ? WHERE passenger_id = ?";
    private final String DELETE = "DELETE FROM passenger WHERE passenger_id = ?";

    private PassengerDao() {
        DATABASE = Database.getInstance();
    }

    public static synchronized PassengerDao getInstance() {
        if (instance == null) {
            instance = new PassengerDao();
        }
        return instance;
    }

    @Override
    public List<Passenger> findAll() {
        List<Passenger> passeggeri = new ArrayList<>();
        Map<Integer, Map<String, String>> result = DATABASE.executeDQL(READALL);
        if (!result.isEmpty()) {
            for (Entry<Integer, Map<String, String>> entry : result.entrySet()) {
                Map<String, String> row = entry.getValue();
                row.put("tipoOggetto", "passenger");
                Passenger passeggero = (Passenger) EntitiesFactory.getInstance().make(row);
                passeggeri.add(passeggero);
            }
        }
        return passeggeri;
    }

    @Override
    public Passenger findById(Integer id) {
        if (id != null && id > 0) {
            Entity passeggero = null;
            Map<Integer, Map<String, String>> result = DATABASE.executeDQL(FINDYID, String.valueOf(id));
            if (result.size() == 1) {
                for (Entry<Integer, Map<String, String>> entry : result.entrySet()) {
                    Map<String, String> row = entry.getValue();
                    row.put("tipoOggetto", "passenger");
                    passeggero = EntitiesFactory.getInstance().make(row);
                }
                return (Passenger) passeggero;
            }
        }
        return null;
    }

    @Override
    public void save(Passenger entity) {
        if (entity != null) {
            DATABASE.executeUpdate(INSERT, entity.getFirst_name(),
                    entity.getLast_name(),
                    entity.getDate() + "",
                    entity.getDocument_no(),
                    entity.getNationality(),
                    entity.getEmail(),
                    entity.getPhone());
        }
    }

    @Override
    public void update(Passenger entity) {
        if (entity != null) {
            DATABASE.executeUpdate(UPDATE, entity.getFirst_name(),
                    entity.getLast_name(),
                    entity.getDate() + "",
                    entity.getDocument_no(),
                    entity.getNationality(),
                    entity.getEmail(),
                    entity.getPhone(),
                    String.valueOf(entity.getId()));
        }
    }

    @Override
    public void delete(Integer id) {
        if (id == null)
            return;
        DATABASE.executeUpdate(DELETE, String.valueOf(id));
    }

}