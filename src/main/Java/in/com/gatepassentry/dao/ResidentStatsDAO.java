package in.com.gatepassentry.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

/**
 * Dashboard counters for one flat.
 * Needs visitors.status and visitors.created_at (see SQL in the notes).
 * Any failing query returns 0 so the dashboard still opens.
 */
public class ResidentStatsDAO {

    public int total(String flat)    { return count("", flat); }
    public int today(String flat)    { return count("AND DATE(created_at) = CURDATE()", flat); }
    public int pending(String flat)  { return count("AND status = 'PENDING'", flat); }
    public int approved(String flat) { return count("AND status = 'APPROVED'", flat); }

    private int count(String extra, String flat) {
        String sql = "SELECT COUNT(*) FROM visitors WHERE flatnumber = ? " + extra;
        try (Connection con = DBOperations.getConnection();
             PreparedStatement p = con.prepareStatement(sql)) {
            p.setString(1, flat);
            try (ResultSet rs = p.executeQuery()) {
                return rs.next() ? rs.getInt(1) : 0;
            }
        } catch (Exception e) {
            e.printStackTrace();
            return 0;
        }
    }
}
