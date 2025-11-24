package com.generation.service;

import com.generation.entities.Entity;
import com.generation.entities.Passenger;
import java.util.List;
import com.generation.dao.PassengerDao;

public final class PassengerService {

    private final PassengerDao passengerDao;
    private static PassengerService instance;

    private PassengerService(){
       passengerDao= PassengerDao.getInstance();
    }

    public static synchronized PassengerService getInstance(){
        if(instance == null){
           instance = new PassengerService();
        }
        return instance;
    }
    
    public void save(Passenger p){
        if(p == null) return;
       
        if(p.getId() == null || p.getId() == 0){
            passengerDao.save(p);
        
        } else {
            passengerDao.update(p);
        }
    }
    
    public List<Passenger> findAll(){
        return passengerDao.findAll();
    }

    public void delete(Integer id){
        if(id != null && id > 0){
            passengerDao.delete(id);
        }
    }

    public Passenger findById(Integer id){
        Entity e = null;
        
        if(id != null && id > 0){
            e = passengerDao.findById(id);
            
            if(e instanceof Passenger){
                return (Passenger) e;
            }
        }
        return null;
    }

}