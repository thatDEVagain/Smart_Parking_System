package com.smartparking.model;

public class DashboardStats {
    private int totalSlots;
    private int availableSlots;
    private int occupiedSlots;
    private int reservedSlots;
    private int maintenanceSlots;
    private int totalUsers;
    private int totalReservations;
    private int pendingReservations;
    private int confirmedReservations;
    private int activeReservations;
    private int completedReservations;
    private int cancelledReservations;

    public DashboardStats() {}

    public int getTotalSlots() { return totalSlots; }
    public void setTotalSlots(int totalSlots) { this.totalSlots = totalSlots; }

    public int getAvailableSlots() { return availableSlots; }
    public void setAvailableSlots(int availableSlots) { this.availableSlots = availableSlots; }

    public int getOccupiedSlots() { return occupiedSlots; }
    public void setOccupiedSlots(int occupiedSlots) { this.occupiedSlots = occupiedSlots; }

    public int getReservedSlots() { return reservedSlots; }
    public void setReservedSlots(int reservedSlots) { this.reservedSlots = reservedSlots; }

    public int getMaintenanceSlots() { return maintenanceSlots; }
    public void setMaintenanceSlots(int maintenanceSlots) { this.maintenanceSlots = maintenanceSlots; }

    public int getTotalUsers() { return totalUsers; }
    public void setTotalUsers(int totalUsers) { this.totalUsers = totalUsers; }

    public int getTotalReservations() { return totalReservations; }
    public void setTotalReservations(int totalReservations) { this.totalReservations = totalReservations; }

    public int getPendingReservations() { return pendingReservations; }
    public void setPendingReservations(int pendingReservations) { this.pendingReservations = pendingReservations; }

    public int getConfirmedReservations() { return confirmedReservations; }
    public void setConfirmedReservations(int confirmedReservations) { this.confirmedReservations = confirmedReservations; }

    public int getActiveReservations() { return activeReservations; }
    public void setActiveReservations(int activeReservations) { this.activeReservations = activeReservations; }

    public int getCompletedReservations() { return completedReservations; }
    public void setCompletedReservations(int completedReservations) { this.completedReservations = completedReservations; }

    public int getCancelledReservations() { return cancelledReservations; }
    public void setCancelledReservations(int cancelledReservations) { this.cancelledReservations = cancelledReservations; }
}
