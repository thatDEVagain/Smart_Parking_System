package com.smartparking.dao;

import com.smartparking.model.DashboardStats;
import com.smartparking.model.Reservation;
import com.smartparking.util.DBConnection;

import java.sql.*;
import java.text.SimpleDateFormat;
import java.util.*;
import java.util.Date;

public class ReservationDAO {

    public boolean hasConflict(int slotId, java.sql.Date date, Time startTime, Time endTime, Integer excludeReservationId) {
        StringBuilder sb = new StringBuilder();
        sb.append("SELECT COUNT(*) FROM reservations ");
        sb.append("WHERE slot_id = ? AND reservation_date = ? ");
        sb.append("AND status IN ('Pending', 'Confirmed', 'Active') ");
        sb.append("AND NOT (end_time <= ? OR start_time >= ?) ");
        if (excludeReservationId != null) {
            sb.append("AND id != ? ");
        }

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sb.toString())) {
            ps.setInt(1, slotId);
            ps.setDate(2, date);
            ps.setTime(3, startTime);
            ps.setTime(4, endTime);
            if (excludeReservationId != null) {
                ps.setInt(5, excludeReservationId);
            }
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
        } catch (SQLException e) {
            System.err.println("[ReservationDAO.hasConflict] Error: " + e.getMessage());
        }
        return false;
    }

    public synchronized String createReservationWithLock(Reservation res) throws SQLException {
        Connection conn = null;
        PreparedStatement psLock = null;
        PreparedStatement psConflict = null;
        PreparedStatement psInsert = null;
        PreparedStatement psUpdateSlot = null;
        ResultSet rs = null;

        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);

            // 1. Lock slot row to serialize concurrent booking attempts for this slot
            String lockSql = "SELECT id, status FROM parking_slots WHERE id = ? FOR UPDATE";
            psLock = conn.prepareStatement(lockSql);
            psLock.setInt(1, res.getSlotId());
            rs = psLock.executeQuery();
            if (!rs.next()) {
                conn.rollback();
                return "SLOT_NOT_FOUND";
            }
            String currentSlotStatus = rs.getString("status");
            if ("Maintenance".equalsIgnoreCase(currentSlotStatus)) {
                conn.rollback();
                return "SLOT_MAINTENANCE";
            }
            rs.close();

            // 2. Server-side conflict check under lock
            String conflictSql = "SELECT COUNT(*) FROM reservations " +
                    "WHERE slot_id = ? AND reservation_date = ? " +
                    "AND status IN ('Pending', 'Confirmed', 'Active') " +
                    "AND NOT (end_time <= ? OR start_time >= ?)";
            psConflict = conn.prepareStatement(conflictSql);
            psConflict.setInt(1, res.getSlotId());
            psConflict.setDate(2, res.getReservationDate());
            psConflict.setTime(3, res.getStartTime());
            psConflict.setTime(4, res.getEndTime());
            rs = psConflict.executeQuery();
            if (rs.next() && rs.getInt(1) > 0) {
                conn.rollback();
                return "TIME_CONFLICT";
            }
            rs.close();

            // 3. Generate unique Reservation Code
            String code = generateReservationCode();
            res.setReservationCode(code);

            // 4. Insert reservation
            String insertSql = "INSERT INTO reservations (reservation_code, user_id, slot_id, vehicle_number, " +
                    "vehicle_type, reservation_date, start_time, end_time, status, notes) " +
                    "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
            psInsert = conn.prepareStatement(insertSql, Statement.RETURN_GENERATED_KEYS);
            psInsert.setString(1, res.getReservationCode());
            psInsert.setInt(2, res.getUserId());
            psInsert.setInt(3, res.getSlotId());
            psInsert.setString(4, res.getVehicleNumber());
            psInsert.setString(5, res.getVehicleType());
            psInsert.setDate(6, res.getReservationDate());
            psInsert.setTime(7, res.getStartTime());
            psInsert.setTime(8, res.getEndTime());
            psInsert.setString(9, res.getStatus() != null ? res.getStatus() : "Confirmed");
            psInsert.setString(10, res.getNotes());

            int rows = psInsert.executeUpdate();
            if (rows > 0) {
                try (ResultSet generatedKeys = psInsert.getGeneratedKeys()) {
                    if (generatedKeys.next()) {
                        res.setId(generatedKeys.getInt(1));
                    }
                }
            }

            // 5. Update slot status to Reserved if the slot is currently Available
            if ("Available".equalsIgnoreCase(currentSlotStatus)) {
                String updateSlotSql = "UPDATE parking_slots SET status = 'Reserved' WHERE id = ?";
                psUpdateSlot = conn.prepareStatement(updateSlotSql);
                psUpdateSlot.setInt(1, res.getSlotId());
                psUpdateSlot.executeUpdate();
            }

            conn.commit();
            return "SUCCESS";

        } catch (SQLException e) {
            if (conn != null) {
                try {
                    conn.rollback();
                } catch (SQLException ex) {
                    // Ignore rollback error
                }
            }
            System.err.println("[ReservationDAO.createReservationWithLock] Error: " + e.getMessage());
            throw e;
        } finally {
            if (rs != null) try { rs.close(); } catch (Exception e) {}
            if (psLock != null) try { psLock.close(); } catch (Exception e) {}
            if (psConflict != null) try { psConflict.close(); } catch (Exception e) {}
            if (psInsert != null) try { psInsert.close(); } catch (Exception e) {}
            if (psUpdateSlot != null) try { psUpdateSlot.close(); } catch (Exception e) {}
            if (conn != null) {
                try {
                    conn.setAutoCommit(true);
                    conn.close();
                } catch (Exception e) {}
            }
        }
    }

    public List<Reservation> getUserReservations(int userId) {
        List<Reservation> list = new ArrayList<>();
        String sql = "SELECT r.*, u.name as user_name, u.email as user_email, u.phone as user_phone, " +
                "s.slot_number, s.parking_area, s.floor, s.slot_type " +
                "FROM reservations r " +
                "JOIN users u ON r.user_id = u.id " +
                "JOIN parking_slots s ON r.slot_id = s.id " +
                "WHERE r.user_id = ? " +
                "ORDER BY r.reservation_date DESC, r.start_time DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapReservation(rs));
                }
            }
        } catch (SQLException e) {
            System.err.println("[ReservationDAO.getUserReservations] Error: " + e.getMessage());
        }
        return list;
    }

    public List<Reservation> getAllReservations(String statusFilter, String dateFilter, String searchKeyword) {
        List<Reservation> list = new ArrayList<>();
        StringBuilder sb = new StringBuilder();
        sb.append("SELECT r.*, u.name as user_name, u.email as user_email, u.phone as user_phone, ");
        sb.append("s.slot_number, s.parking_area, s.floor, s.slot_type ");
        sb.append("FROM reservations r ");
        sb.append("JOIN users u ON r.user_id = u.id ");
        sb.append("JOIN parking_slots s ON r.slot_id = s.id ");
        sb.append("WHERE 1=1 ");

        List<Object> params = new ArrayList<>();
        if (statusFilter != null && !statusFilter.trim().isEmpty() && !statusFilter.equalsIgnoreCase("ALL")) {
            sb.append("AND r.status = ? ");
            params.add(statusFilter.trim());
        }
        if (dateFilter != null && !dateFilter.trim().isEmpty()) {
            sb.append("AND r.reservation_date = ? ");
            params.add(java.sql.Date.valueOf(dateFilter.trim()));
        }
        if (searchKeyword != null && !searchKeyword.trim().isEmpty()) {
            sb.append("AND (r.reservation_code LIKE ? OR u.name LIKE ? OR r.vehicle_number LIKE ? OR s.slot_number LIKE ?) ");
            String kw = "%" + searchKeyword.trim() + "%";
            params.add(kw);
            params.add(kw);
            params.add(kw);
            params.add(kw);
        }

        sb.append("ORDER BY r.reservation_date DESC, r.start_time DESC");

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sb.toString())) {
            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapReservation(rs));
                }
            }
        } catch (SQLException e) {
            System.err.println("[ReservationDAO.getAllReservations] Error: " + e.getMessage());
        }
        return list;
    }

    public Reservation getById(int id) {
        String sql = "SELECT r.*, u.name as user_name, u.email as user_email, u.phone as user_phone, " +
                "s.slot_number, s.parking_area, s.floor, s.slot_type " +
                "FROM reservations r " +
                "JOIN users u ON r.user_id = u.id " +
                "JOIN parking_slots s ON r.slot_id = s.id " +
                "WHERE r.id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapReservation(rs);
                }
            }
        } catch (SQLException e) {
            System.err.println("[ReservationDAO.getById] Error: " + e.getMessage());
        }
        return null;
    }

    public Reservation getByCode(String code) {
        String sql = "SELECT r.*, u.name as user_name, u.email as user_email, u.phone as user_phone, " +
                "s.slot_number, s.parking_area, s.floor, s.slot_type " +
                "FROM reservations r " +
                "JOIN users u ON r.user_id = u.id " +
                "JOIN parking_slots s ON r.slot_id = s.id " +
                "WHERE r.reservation_code = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, code);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapReservation(rs);
                }
            }
        } catch (SQLException e) {
            System.err.println("[ReservationDAO.getByCode] Error: " + e.getMessage());
        }
        return null;
    }

    public boolean cancelReservation(int reservationId, int userId, boolean isAdmin) {
        Reservation res = getById(reservationId);
        if (res == null) return false;
        if (!isAdmin && res.getUserId() != userId) return false;
        if ("Completed".equalsIgnoreCase(res.getStatus()) || "Cancelled".equalsIgnoreCase(res.getStatus())) {
            return false;
        }

        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);

            String updateResSql = "UPDATE reservations SET status = 'Cancelled' WHERE id = ?";
            try (PreparedStatement ps = conn.prepareStatement(updateResSql)) {
                ps.setInt(1, reservationId);
                ps.executeUpdate();
            }

            // Check if there are other active reservations for this slot
            String checkActiveSql = "SELECT COUNT(*) FROM reservations WHERE slot_id = ? AND status IN ('Pending', 'Confirmed', 'Active')";
            boolean hasOtherActive = false;
            try (PreparedStatement psCheck = conn.prepareStatement(checkActiveSql)) {
                psCheck.setInt(1, res.getSlotId());
                try (ResultSet rs = psCheck.executeQuery()) {
                    if (rs.next() && rs.getInt(1) > 0) {
                        hasOtherActive = true;
                    }
                }
            }

            if (!hasOtherActive) {
                String updateSlotSql = "UPDATE parking_slots SET status = 'Available' WHERE id = ? AND status != 'Maintenance'";
                try (PreparedStatement psSlot = conn.prepareStatement(updateSlotSql)) {
                    psSlot.setInt(1, res.getSlotId());
                    psSlot.executeUpdate();
                }
            }

            conn.commit();
            return true;
        } catch (SQLException e) {
            if (conn != null) {
                try { conn.rollback(); } catch (SQLException ex) {}
            }
            System.err.println("[ReservationDAO.cancelReservation] Error: " + e.getMessage());
        } finally {
            if (conn != null) {
                try {
                    conn.setAutoCommit(true);
                    conn.close();
                } catch (Exception e) {}
            }
        }
        return false;
    }

    public boolean updateStatus(int reservationId, String newStatus) {
        Reservation res = getById(reservationId);
        if (res == null) return false;

        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);

            String updateResSql = "UPDATE reservations SET status = ? WHERE id = ?";
            try (PreparedStatement ps = conn.prepareStatement(updateResSql)) {
                ps.setString(1, newStatus);
                ps.setInt(2, reservationId);
                ps.executeUpdate();
            }

            // Adjust slot status based on new reservation status
            if ("Completed".equalsIgnoreCase(newStatus) || "Cancelled".equalsIgnoreCase(newStatus) || "Rejected".equalsIgnoreCase(newStatus)) {
                String checkActiveSql = "SELECT COUNT(*) FROM reservations WHERE slot_id = ? AND status IN ('Pending', 'Confirmed', 'Active')";
                boolean hasOtherActive = false;
                try (PreparedStatement psCheck = conn.prepareStatement(checkActiveSql)) {
                    psCheck.setInt(1, res.getSlotId());
                    try (ResultSet rs = psCheck.executeQuery()) {
                        if (rs.next() && rs.getInt(1) > 0) {
                            hasOtherActive = true;
                        }
                    }
                }
                if (!hasOtherActive) {
                    String updateSlotSql = "UPDATE parking_slots SET status = 'Available' WHERE id = ? AND status != 'Maintenance'";
                    try (PreparedStatement psSlot = conn.prepareStatement(updateSlotSql)) {
                        psSlot.setInt(1, res.getSlotId());
                        psSlot.executeUpdate();
                    }
                }
            } else if ("Active".equalsIgnoreCase(newStatus)) {
                String updateSlotSql = "UPDATE parking_slots SET status = 'Occupied' WHERE id = ? AND status != 'Maintenance'";
                try (PreparedStatement psSlot = conn.prepareStatement(updateSlotSql)) {
                    psSlot.setInt(1, res.getSlotId());
                    psSlot.executeUpdate();
                }
            } else if ("Confirmed".equalsIgnoreCase(newStatus)) {
                String updateSlotSql = "UPDATE parking_slots SET status = 'Reserved' WHERE id = ? AND status = 'Available'";
                try (PreparedStatement psSlot = conn.prepareStatement(updateSlotSql)) {
                    psSlot.setInt(1, res.getSlotId());
                    psSlot.executeUpdate();
                }
            }

            conn.commit();
            return true;
        } catch (SQLException e) {
            if (conn != null) {
                try { conn.rollback(); } catch (SQLException ex) {}
            }
            System.err.println("[ReservationDAO.updateStatus] Error: " + e.getMessage());
        } finally {
            if (conn != null) {
                try {
                    conn.setAutoCommit(true);
                    conn.close();
                } catch (Exception e) {}
            }
        }
        return false;
    }

    public DashboardStats getDashboardStats() {
        DashboardStats stats = new DashboardStats();
        try (Connection conn = DBConnection.getConnection()) {
            // Slot stats
            String slotSql = "SELECT " +
                    "COUNT(*) as total, " +
                    "SUM(CASE WHEN status = 'Available' THEN 1 ELSE 0 END) as available, " +
                    "SUM(CASE WHEN status = 'Occupied' THEN 1 ELSE 0 END) as occupied, " +
                    "SUM(CASE WHEN status = 'Reserved' THEN 1 ELSE 0 END) as reserved, " +
                    "SUM(CASE WHEN status = 'Maintenance' THEN 1 ELSE 0 END) as maintenance " +
                    "FROM parking_slots";
            try (PreparedStatement ps = conn.prepareStatement(slotSql);
                 ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    stats.setTotalSlots(rs.getInt("total"));
                    stats.setAvailableSlots(rs.getInt("available"));
                    stats.setOccupiedSlots(rs.getInt("occupied"));
                    stats.setReservedSlots(rs.getInt("reserved"));
                    stats.setMaintenanceSlots(rs.getInt("maintenance"));
                }
            }

            // User count
            String userSql = "SELECT COUNT(*) FROM users";
            try (PreparedStatement ps = conn.prepareStatement(userSql);
                 ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    stats.setTotalUsers(rs.getInt(1));
                }
            }

            // Reservation stats
            String resSql = "SELECT " +
                    "COUNT(*) as total, " +
                    "SUM(CASE WHEN status = 'Pending' THEN 1 ELSE 0 END) as pending, " +
                    "SUM(CASE WHEN status = 'Confirmed' THEN 1 ELSE 0 END) as confirmed, " +
                    "SUM(CASE WHEN status = 'Active' THEN 1 ELSE 0 END) as active, " +
                    "SUM(CASE WHEN status = 'Completed' THEN 1 ELSE 0 END) as completed, " +
                    "SUM(CASE WHEN status = 'Cancelled' THEN 1 ELSE 0 END) as cancelled " +
                    "FROM reservations";
            try (PreparedStatement ps = conn.prepareStatement(resSql);
                 ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    stats.setTotalReservations(rs.getInt("total"));
                    stats.setPendingReservations(rs.getInt("pending"));
                    stats.setConfirmedReservations(rs.getInt("confirmed"));
                    stats.setActiveReservations(rs.getInt("active"));
                    stats.setCompletedReservations(rs.getInt("completed"));
                    stats.setCancelledReservations(rs.getInt("cancelled"));
                }
            }
        } catch (SQLException e) {
            System.err.println("[ReservationDAO.getDashboardStats] Error: " + e.getMessage());
        }
        return stats;
    }

    public Map<String, Integer> getWeeklyTrends() {
        Map<String, Integer> map = new LinkedHashMap<>();
        String sql = "SELECT DATE_FORMAT(reservation_date, '%b %d') as r_date, COUNT(*) as count " +
                "FROM reservations " +
                "WHERE reservation_date >= DATE_SUB(CURDATE(), INTERVAL 6 DAY) " +
                "GROUP BY reservation_date ORDER BY reservation_date ASC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                map.put(rs.getString("r_date"), rs.getInt("count"));
            }
        } catch (SQLException e) {
            System.err.println("[ReservationDAO.getWeeklyTrends] Error: " + e.getMessage());
        }
        return map;
    }

    public Map<String, Integer> getVehicleTypeDistribution() {
        Map<String, Integer> map = new LinkedHashMap<>();
        String sql = "SELECT vehicle_type, COUNT(*) as count FROM reservations GROUP BY vehicle_type";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                map.put(rs.getString("vehicle_type"), rs.getInt("count"));
            }
        } catch (SQLException e) {
            System.err.println("[ReservationDAO.getVehicleTypeDistribution] Error: " + e.getMessage());
        }
        return map;
    }

    private String generateReservationCode() {
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy");
        int randomNum = 10000 + new Random().nextInt(90000);
        return "RES-" + sdf.format(new Date()) + "-" + randomNum;
    }

    private Reservation mapReservation(ResultSet rs) throws SQLException {
        Reservation r = new Reservation();
        r.setId(rs.getInt("id"));
        r.setReservationCode(rs.getString("reservation_code"));
        r.setUserId(rs.getInt("user_id"));
        r.setSlotId(rs.getInt("slot_id"));
        r.setVehicleNumber(rs.getString("vehicle_number"));
        r.setVehicleType(rs.getString("vehicle_type"));
        r.setReservationDate(rs.getDate("reservation_date"));
        r.setStartTime(rs.getTime("start_time"));
        r.setEndTime(rs.getTime("end_time"));
        r.setStatus(rs.getString("status"));
        r.setNotes(rs.getString("notes"));
        r.setCreatedAt(rs.getTimestamp("created_at"));

        // Presentation fields
        try { r.setUserName(rs.getString("user_name")); } catch (SQLException ignored) {}
        try { r.setUserEmail(rs.getString("user_email")); } catch (SQLException ignored) {}
        try { r.setUserPhone(rs.getString("user_phone")); } catch (SQLException ignored) {}
        try { r.setSlotNumber(rs.getString("slot_number")); } catch (SQLException ignored) {}
        try { r.setParkingArea(rs.getString("parking_area")); } catch (SQLException ignored) {}
        try { r.setFloor(rs.getString("floor")); } catch (SQLException ignored) {}
        try { r.setSlotType(rs.getString("slot_type")); } catch (SQLException ignored) {}

        return r;
    }
}
