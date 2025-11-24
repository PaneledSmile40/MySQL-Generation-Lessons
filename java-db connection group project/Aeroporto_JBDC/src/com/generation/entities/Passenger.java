package com.generation.entities;

import java.time.LocalDate;

public class Passenger extends Entity {

    private String first_name;
    private String last_name;
    private LocalDate date;
    private String document_no;
    private String nationality;
    private String email;
    private String phone;

    public Passenger() {

    }

    public Passenger(Integer id, String first_name, String last_name, LocalDate date, String document_no,
            String nationality, String email, String phone) {
        super(id);
        this.first_name = first_name;
        this.last_name = last_name;
        this.date = date;
        this.document_no = document_no;
        this.nationality = nationality;
        this.email = email;
        this.phone = phone;
    }

    public Integer getPassenger_id() {
        return super.getId();
    }

    public void setPassenger_id(Integer id) {
        super.setId(id);
    }

    public String getFirst_name() {
        return first_name;
    }

    public void setFirst_name(String first_name) {
        this.first_name = first_name;
    }

    public String getLast_name() {
        return last_name;
    }

    public void setLast_name(String last_name) {
        this.last_name = last_name;
    }

    public LocalDate getDate() {
        return date;
    }

    public void setDate(LocalDate date) {
        this.date = date;
    }

    public String getDocument_no() {
        return document_no;
    }

    public void setDocument_no(String document_no) {
        this.document_no = document_no;
    }

    public String getNationality() {
        return nationality;
    }

    public void setNationality(String nationality) {
        this.nationality = nationality;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    @Override
    public String toString() {
        return "Passenger [" + super.toString() + "] first_name=" + first_name + ", last_name=" + last_name + ", date="
                + date + ", document_no="
                + document_no + ", nationality=" + nationality + ", email=" + email + ", phone=" + phone;
    }

}
