package com.generation.controller;

import java.util.Map;

import com.generation.entities.EntitiesFactory;
import com.generation.entities.Entity;
import com.generation.entities.Passenger;
import com.generation.service.PassengerService;
import com.generation.view.View;

public class PassengerController {
    private final PassengerService passengerService;
    private final View view;

    public PassengerController() {
        passengerService = PassengerService.getInstance();
        view = new View("templates");
    }

    public String list() {
        String passengersList = new String();
        for (Passenger p : passengerService.findAll()) {
            passengersList += view.render(p) + "\n";
        }
        return passengersList;
    }

    public void inserisciPassenger(Map<String, String> map) {
        map.put("tipoOggetto", "PASSENGER");
        Entity p = EntitiesFactory.getInstance().make(map);
        if (p instanceof Passenger passenger) {
            passengerService.save(passenger);
        }
    }

    public void aggiornaPassenger(Passenger p) {
        passengerService.save(p);
    }

    public void aggiornaPassenger(Map<String, String> map) {
        map.put("tipoOggetto", "PASSENGER");
        Entity e = EntitiesFactory.getInstance().make(map);
        if (e instanceof Passenger p) {
            passengerService.save(p);
        }
    }

    public void eliminaPassenger(Integer id) {
        passengerService.delete(id);
    }

    public String findById(Integer id) {
        Passenger p = passengerService.findById(id);
        if (p != null) {
            return view.render(p);
        }
        return "Passenger not found with ID: " + id;
    }

    public Passenger findPassengerById(Integer id) {
        return passengerService.findById(id);
    }
}
