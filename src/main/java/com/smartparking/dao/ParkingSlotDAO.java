package com.smartparking.dao;

import com.smartparking.model.ParkingSlot;
import com.smartparking.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ParkingSlotDAO {

    public List<ParkingSlot> getAllSlots() {
        List<ParkingSlot> list = new ArrayList<>();
        String sql = "SELECT * FROM parking_slots ORDER BY floor ASC, slot_number ASC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(mapSlot(rs));
            }
        } catch (SQLException e) {
            System.err.println("[ParkingSlotDAO.getAllSlots] Error: " + e.getMessage());
        }
        return list;
    }

    public List<ParkingSlot> getAvailableSlots() {
        List<ParkingSlot> list = new ArrayList<>();
        String sql = "SELECT * FROM parking_slots WHERE status = 'Available' ORDER BY floor ASC, slot_number ASC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(mapSlot(rs));
            }
        } catch (SQLException e) {
            System.err.println("[ParkingSlotDAO.getAvailableSlots] Error: " + e.getMessage());
        }
        return list;
    }

    public List<ParkingSlot> filterSlots(String area, String floor, String vehicleType, String slotType, String status) {
        List<ParkingSlot> list = new ArrayList<>();
        StringBuilder sb = new StringBuilder("SELECT * FROM parking_slots WHERE 1=1 ");
        List<Object> params = new ArrayList<>();

        if (area != null && !area.trim().isEmpty() && !area.equalsIgnoreCase("ALL")) {
            sb.append("AND parking_area = ? ");
            params.add(area.trim());
        }
        if (floor != null && !floor.trim().isEmpty() && !floor.equalsIgnoreCase("ALL")) {
            sb.append("AND floor = ? ");
            params.add(floor.trim());
        }
        if (vehicleType != null && !vehicleType.trim().isEmpty() && !vehicleType.equalsIgnoreCase("ALL")) {
            sb.append("AND vehicle_type = ? ");
            params.add(vehicleType.trim());
        }
        if (slotType != null && !slotType.trim().isEmpty() && !slotType.equalsIgnoreCase("ALL")) {
            sb.append("AND slot_type = ? ");
            params.add(slotType.trim());
        }
        if (status != null && !status.trim().isEmpty() && !status.equalsIgnoreCase("ALL")) {
            sb.append("AND status = ? ");
            params.add(status.trim());
        }

        sb.append("ORDER BY floor ASC, slot_number ASC");

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sb.toString())) {
            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapSlot(rs));
                }
            }
        } catch (SQLException e) {
            System.err.println("[ParkingSlotDAO.filterSlots] Error: " + e.getMessage());
        }
        return list;
    }

    public ParkingSlot findById(int id) {
        String sql = "SELECT * FROM parking_slots WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapSlot(rs);
                }
            }
        } catch (SQLException e) {
            System.err.println("[ParkingSlotDAO.findById] Error: " + e.getMessage());
        }
        return null;
    }

    public ParkingSlot findBySlotNumber(String slotNumber) {
        String sql = "SELECT * FROM parking_slots WHERE slot_number = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, slotNumber);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapSlot(rs);
                }
            }
        } catch (SQLException e) {
            System.err.println("[ParkingSlotDAO.findBySlotNumber] Error: " + e.getMessage());
        }
        return null;
    }

    public boolean addSlot(ParkingSlot slot) {
        String sql = "INSERT INTO parking_slots (slot_number, parking_area, floor, vehicle_type, slot_type, status, description) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, slot.getSlotNumber().trim().toUpperCase());
            ps.setString(2, slot.getParkingArea());
            ps.setString(3, slot.getFloor());
            ps.setString(4, slot.getVehicleType());
            ps.setString(5, slot.getSlotType());
            ps.setString(6, slot.getStatus() != null ? slot.getStatus() : "Available");
            ps.setString(7, slot.getDescription());

            int rows = ps.executeUpdate();
            if (rows > 0) {
                try (ResultSet rs = ps.getGeneratedKeys()) {
                    if (rs.next()) {
                        slot.setId(rs.getInt(1));
                    }
                }
                return true;
            }
        } catch (SQLException e) {
            System.err.println("[ParkingSlotDAO.addSlot] Error: " + e.getMessage());
        }
        return false;
    }

    public boolean updateSlot(ParkingSlot slot) {
        String sql = "UPDATE parking_slots SET parking_area = ?, floor = ?, vehicle_type = ?, slot_type = ?, status = ?, description = ? " +
                "WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, slot.getParkingArea());
            ps.setString(2, slot.getFloor());
            ps.setString(3, slot.getVehicleType());
            ps.setString(4, slot.getSlotType());
            ps.setString(5, slot.getStatus());
            ps.setString(6, slot.getDescription());
            ps.setInt(7, slot.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("[ParkingSlotDAO.updateSlot] Error: " + e.getMessage());
        }
        return false;
    }

    public boolean hasActiveReservations(int slotId) {
        String sql = "SELECT COUNT(*) FROM reservations WHERE slot_id = ? AND status IN ('Pending', 'Confirmed', 'Active')";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, slotId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
        } catch (SQLException e) {
            System.err.println("[ParkingSlotDAO.hasActiveReservations] Error: " + e.getMessage());
        }
        return false;
    }

    public boolean deleteSlot(int id) {
        if (hasActiveReservations(id)) {
            return false;
        }
        String sql = "DELETE FROM parking_slots WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("[ParkingSlotDAO.deleteSlot] Error: " + e.getMessage());
        }
        return false;
    }

    public boolean updateStatus(int slotId, String status) {
        String sql = "UPDATE parking_slots SET status = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, slotId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("[ParkingSlotDAO.updateStatus] Error: " + e.getMessage());
        }
        return false;
    }

    public int countByStatus(String status) {
        String sql = "SELECT COUNT(*) FROM parking_slots WHERE status = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        } catch (SQLException e) {
            System.err.println("[ParkingSlotDAO.countByStatus] Error: " + e.getMessage());
        }
        return 0;
    }

    public int getTotalSlots() {
        String sql = "SELECT COUNT(*) FROM parking_slots";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            System.err.println("[ParkingSlotDAO.getTotalSlots] Error: " + e.getMessage());
        }
        return 0;
    }

    public List<String> getAllFloors() {
        List<String> list = new ArrayList<>();
        String sql = "SELECT DISTINCT floor FROM parking_slots ORDER BY floor ASC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(rs.getString(1));
            }
        } catch (SQLException e) {
            System.err.println("[ParkingSlotDAO.getAllFloors] Error: " + e.getMessage());
        }
        return list;
    }

    public List<String> getAllAreas() {
        List<String> list = new ArrayList<>();
        String sql = "SELECT DISTINCT parking_area FROM parking_slots ORDER BY parking_area ASC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(rs.getString(1));
            }
        } catch (SQLException e) {
            System.err.println("[ParkingSlotDAO.getAllAreas] Error: " + e.getMessage());
        }
        return list;
    }

    private ParkingSlot mapSlot(ResultSet rs) throws SQLException {
        ParkingSlot s = new ParkingSlot();
        s.setId(rs.getInt("id"));
        s.setSlotNumber(rs.getString("slot_number"));
        s.setParkingArea(rs.getString("parking_area"));
        s.setFloor(rs.getString("floor"));
        s.setVehicleType(rs.getString("vehicle_type"));
        s.setSlotType(rs.getString("slot_type"));
        s.setStatus(rs.getString("status"));
        s.setDescription(rs.getString("description"));
        s.setCreatedAt(rs.getTimestamp("created_at"));
        return s;
    }
}
