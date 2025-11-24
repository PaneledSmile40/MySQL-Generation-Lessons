package com.generation.entities;

public class Baggage extends Entity {

    private String tag_code;
    private Double weight_kg;
    private boolean is_oversize;
    private String ticket_id;

    public Baggage() {

    }

    public Baggage(Integer id, String tag_code, Double weight_kg, boolean is_oversize, String ticket_id) {
        super(id);
        this.tag_code = tag_code;
        this.weight_kg = weight_kg;
        this.is_oversize = is_oversize;
        this.ticket_id = ticket_id;
    }

    public Integer getBag_id() {
        return super.getId();
    }

    public void setBag_id(Integer id) {
        super.setId(id);
    }

    public String getTag_code() {
        return tag_code;
    }

    public void setTag_code(String tag_code) {
        this.tag_code = tag_code;
    }

    public Double getWeight_kg() {
        return weight_kg;
    }

    public void setWeight_kg(Double weight_kg) {
        this.weight_kg = weight_kg;
    }

    public boolean isIs_oversize() {
        return is_oversize;
    }

    public void setIs_oversize(boolean is_oversize) {
        this.is_oversize = is_oversize;
    }

    public String getTicket_id() {
        return ticket_id;
    }

    public void setTicket_id(String ticket_id) {
        this.ticket_id = ticket_id;
    }

    @Override
    public String toString() {
        return "Baggage [" + super.toString() + "] tag_code=" + tag_code + ", weight_kg=" + weight_kg + ", is_oversize="
                +
                is_oversize + ", ticket_id=" + ticket_id;
    }

}