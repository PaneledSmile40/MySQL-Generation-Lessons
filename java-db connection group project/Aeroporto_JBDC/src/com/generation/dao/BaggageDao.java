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

public final class BaggageDao implements GenericDao<Baggage> {

    private final IDatabase DATABASE;
    private static BaggageDao instance;

    private final String INSERT = "INSERT INTO baggage (tag_code,weight_kg,is_oversize) VALUES(?,?,?)";
    private final String READALL = "SELECT * FROM baggage";
    private final String FINDYID = "SELECT * FROM baggage WHERE bag_id = ?";
    private final String FINDBYTAG_CODE = "SELECT * FROM baggage WHERE tag_code = ?";
    private final String UPDATE = "UPDATE baggage SET tag_code = ?, weight_kg = ?, is_oversize = ? WHERE bag_id = ?";
    private final String DELETE = "DELETE FROM baggage WHERE bag_id = ?";

    private BaggageDao() {
        DATABASE = Database.getInstance();
    }

    public static synchronized BaggageDao getInstance() {
        if (instance == null) {
            instance = new BaggageDao();
        }
        return instance;
    }

    @Override
    public List<Baggage> findAll() {
        List<Baggage> baggages = new ArrayList<>();
        Map<Integer, Map<String, String>> result = DATABASE.executeDQL(READALL);
        System.out.println(result);
        if (!result.isEmpty()) {
            for (Entry<Integer, Map<String, String>> entry : result.entrySet()) {
                Map<String, String> row = entry.getValue();
                row.put("tipoOggetto", "baggage");
                Baggage baggage = (Baggage) EntitiesFactory.getInstance().make(row);
                baggages.add(baggage);
            }
        }
        return baggages;
    }

    @Override
    public Baggage findById(Integer id) {
        if (id != null && id > 0) {
            Entity baggage = null;
            Map<Integer, Map<String, String>> result = DATABASE.executeDQL(FINDYID, String.valueOf(id));
            if (result.size() == 1) {
                for (Entry<Integer, Map<String, String>> entry : result.entrySet()) {
                    Map<String, String> row = entry.getValue();
                    row.put("tipoOggetto", "baggage");
                    baggage = EntitiesFactory.getInstance().make(row);
                }
                return (Baggage) baggage;
            }
        }
        return null;
    }

    public Baggage findByTag_code(String tag_code) {
        if (tag_code != null && !tag_code.isBlank()) {
            Entity baggage = null;
            Map<Integer, Map<String, String>> result = DATABASE.executeDQL(FINDBYTAG_CODE, tag_code);
            if (result.size() == 1) {
                for (Entry<Integer, Map<String, String>> entry : result.entrySet()) {
                    Map<String, String> row = entry.getValue();
                    row.put("tipoOggetto", "baggage");
                    baggage = EntitiesFactory.getInstance().make(row);
                }
                return (Baggage) baggage;
            }
        }
        return null;
    }

    @Override
    public void save(Baggage entity) {
        if (entity != null) {
            DATABASE.executeUpdate(INSERT, entity.getTag_code(),
                    entity.getWeight_kg() + "",
                    entity.isIs_oversize() + "");
        }
    }

    @Override
    public void update(Baggage entity) {
        if (entity != null) {
            DATABASE.executeUpdate(UPDATE, entity.getTag_code(),
                    entity.getWeight_kg() + "",
                    entity.isIs_oversize() + "");
        }
    }

    @Override
    public void delete(Integer id) {
        if (id == null)
            return;
        DATABASE.executeUpdate(DELETE, String.valueOf(id));
    }

}
