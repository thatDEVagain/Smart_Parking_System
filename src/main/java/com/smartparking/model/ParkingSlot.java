package com.smartparking.model;

import java.sql.Timestamp;

public class ParkingSlot {
    private int id;
    private String slotNumber;
    private String parkingArea;
    private String floor;
    private String vehicleType;  // Car, Bike, EV
    private String slotType;     // Standard, Compact, EV Charging, Disabled, VIP
    private String status;       // Available, Reserved, Occupied, Maintenance
    private String description;
    private Timestamp createdAt;

    public ParkingSlot() {
        this.status = "Available";
    }

    public ParkingSlot(String slotNumber, String parkingArea, String floor, String vehicleType, String slotType, String status, String description) {
        this.slotNumber = slotNumber;
        this.parkingArea = parkingArea;
        this.floor = floor;
        this.vehicleType = vehicleType;
        this.slotType = slotType;
        this.status = status;
        this.description = description;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getSlotNumber() { return slotNumber; }
    public void setSlotNumber(String slotNumber) { this.slotNumber = slotNumber; }

    public String getParkingArea() { return parkingArea; }
    public void setParkingArea(String parkingArea) { this.parkingArea = parkingArea; }

    public String getFloor() { return floor; }
    public void setFloor(String floor) { this.floor = floor; }

    public String getVehicleType() { return vehicleType; }
    public void setVehicleType(String vehicleType) { this.vehicleType = vehicleType; }

    public String getSlotType() { return slotType; }
    public void setSlotType(String slotType) { this.slotType = slotType; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }
}
