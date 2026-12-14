package com.vas.model;

public class Booking {
    private String id, date, time, pet, status;

    public Booking(String id, String date, String time, String pet, String status) {
        this.id = id;
        this.date = date;
        this.time = time;
        this.pet = pet;
        this.status = status;
    }

    public String getId() { return id; }
    public String getDate() { return date; }
    public String getTime() { return time; }
    public String getPet() { return pet; }
    public String getStatus() { return status; }
}

