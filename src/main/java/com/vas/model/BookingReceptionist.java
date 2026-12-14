package com.vas.model;

public class BookingReceptionist {
    private int id;
    private String customerName;
    private String status;

    public BookingReceptionist(int id, String customerName, String status) {
        this.id = id;
        this.customerName = customerName;
        this.status = status;
    }

    public int getId() {
        return id;
    }

    public String getCustomerName() {
        return customerName;
    }

    public String getStatus() {
        return status;
    }
}
