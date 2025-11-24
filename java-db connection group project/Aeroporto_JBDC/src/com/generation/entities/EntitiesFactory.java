package com.generation.entities;

import java.util.Map;

public class EntitiesFactory implements IFactoryEntities {

    private static EntitiesFactory instance;

    private EntitiesFactory() {
    }

    public static synchronized EntitiesFactory getInstance() {
        if (instance == null) {
            instance = new EntitiesFactory();
        }
        return instance;
    }

    public static Entity make(String tipologia) {
        Entity e = null;
        switch (tipologia.toUpperCase()) {
            case "TICKET":
                e = new Ticket();
                break;

            case "PASSENGER":
                e = new Passenger();
                break;

            case "BAGGAGE":
                e = new Baggage();
                break;

            default:
                System.out.println("ATTENZIONE: tipologia " + tipologia + " non riconosciuta. ERRORE");

        }
        return e;
    }

    @Override
    public Entity make(Map<String, String> map) {
        Entity e = null;

        if (map.containsKey("tipoOggetto")) {
            String valore = map.get("tipoOggetto");
            e = make(valore);
        }
        map.remove("tipoOggetto");

        if (e != null)
            e.fromMap(map);
        return e;
    }

}
