package com.generation.dao;

import java.util.List;
import com.generation.entities.Entity;

public interface GenericDao <T extends Entity> {
    
    List<T> findAll();
    T findById(Integer id);
    void save(T entity);
    void update(T entity);
    void delete(Integer id);
    
}
