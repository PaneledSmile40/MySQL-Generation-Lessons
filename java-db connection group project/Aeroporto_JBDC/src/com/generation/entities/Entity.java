package com.generation.entities;

public class Entity implements IMappable {

    private Integer id;

    public Entity() {}

    public Entity(Integer id) {
        this.id = id;
    }

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    @Override
    public String toString() {
        return "[Entity ID: " + id + "]";
    }
}
