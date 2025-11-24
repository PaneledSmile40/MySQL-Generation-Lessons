package com.generation.controller;

import java.util.Map;

import com.generation.entities.Baggage;
import com.generation.entities.EntitiesFactory;
import com.generation.entities.Entity;
import com.generation.service.BaggageService;
import com.generation.view.View;

public class BaggageController {
    private final BaggageService baggageService;
    private final View view;

    public BaggageController() {
        baggageService = BaggageService.getInstance();
        view = new View("templates");
    }

    // richieste possibili

    public String list() {
        String baggageGraficato = new String();
        for (Baggage a : baggageService.findAll()) {
            baggageGraficato += view.render(a);
        }
        return baggageGraficato;
    }

    public void inserisciBaggage(Map<String, String> map) {
        Entity a = EntitiesFactory.getInstance().make(map);
        baggageService.save((Baggage) a);
    }

    public void aggiornaBaggage(Baggage a) {
        baggageService.save(a);
    }

    public void aggiornaBaggage(Map<String, String> map) {
        map.put("tipoOggetto", "Baggage");
        Entity e = EntitiesFactory.getInstance().make(map);
        if (e instanceof Baggage a) {
            baggageService.save(a);
        }
    }

    public Baggage findByTag_code(String nome) {
        return baggageService.findByTag_code(nome);
    }

    public void eliminaBaggage(Integer id) {
        baggageService.delete(id);
    }

    public String findById(Integer id) {
        return view.render(baggageService.findById(id));
    }

}
