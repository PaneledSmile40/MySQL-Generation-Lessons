package com.generation.service;

import java.util.List;
import com.generation.dao.BaggageDao;
import com.generation.entities.Baggage;
import com.generation.entities.Entity;

public final class BaggageService {

    private final BaggageDao baggageDao;
    private static BaggageService instance;

    private BaggageService() {
        baggageDao = BaggageDao.getInstance();
    }

    public static synchronized BaggageService getInstance() {
        if (instance == null) {
            instance = new BaggageService();
        }
        return instance;
    }

    public void save(Baggage b) {
        if (b == null)
            return;

        if (b.getId() == null || b.getId() == 0) {
            baggageDao.save(b);

        } else {
            baggageDao.update(b);
        }
    }

    public void delete(Integer id) {
        if (id != null && id > 0) {
            baggageDao.delete(id);
        }
    }

    public List<Baggage> findAll() {
        return baggageDao.findAll();
    }

    public Baggage findById(Integer id) {
        Entity e = null;

        if (id != null && id > 0) {
            e = baggageDao.findById(id);

            if (e instanceof Baggage) {
                return (Baggage) e;
            }
        }
        return null;
    }

    public Baggage findByTag_code(String tag_code) {
        Entity e = null;

        if (tag_code != null && !tag_code.isBlank()) {
            e = baggageDao.findByTag_code(tag_code);

            if (e instanceof Baggage) {
                return (Baggage) e;
            }
        }
        return null;
    }

}
