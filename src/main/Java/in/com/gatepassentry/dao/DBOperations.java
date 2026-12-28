package in.com.gatepassentry.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import in.com.gatepassentry.model.Visitors;

public class DBOperations {
    public static Connection getConnection() {
        Connection con = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/gateentryDB",
                    "root",
                    "Shraddha@11");

            System.out.println("Database Connected Successfully!");

        } catch (Exception e) {
            e.printStackTrace();
        }
        return con;
    }

    public static boolean emailExists(String email) throws SQLException {
        String q = "SELECT 1 FROM users WHERE email = ?";
        try (Connection con = getConnection(); PreparedStatement p = con.prepareStatement(q)) {
            p.setString(1, email);
            try (ResultSet rs = p.executeQuery()) {
                return rs.next();
            }
        }
    }

    public static void Register(String name, String email, String role, String password) throws SQLException {
        Connection con = getConnection();
        String query = "insert into users (name,email,role,password)values(?,?,?,?)";
        try (PreparedStatement p = con.prepareStatement(query)) {
            p.setString(1, name);
            p.setString(2, email);
            p.setString(3, role);
            p.setString(4, password);
            int rs = p.executeUpdate();
            if (rs > 1) {
                System.out.println("Data Inserted Successfully");
            }
        }
    }

    public static String Login(String email, String role, String password) throws SQLException {
        Connection con = getConnection();
        String query = "Select name,password from users where email = ? AND role = ?";
        String spassword = "";
        String sname = "";
        try (PreparedStatement p = con.prepareStatement(query)) {
            p.setString(1, email);
            p.setString(2, role);
            ResultSet rs = p.executeQuery();

            while (rs.next()) {
                spassword = rs.getString("password");
                sname = rs.getString("name");
            }
            if (spassword.equals(password)) {
                return sname;
            }

        }
        return null;
    }

    public static void registervisitors(
            String[] visitorNames,
            String mobile,
            String purpose,
            String vehiclenumber,
            String email,
            String address,
            String persontomeet,
            String flatnumber,
            String visitortype,
            String registrationSource) throws SQLException {

        if (visitorNames == null || visitorNames.length == 0) {
            throw new SQLException("At least one visitor is required.");
        }

        String query = "INSERT INTO visitors "
                + "(visitorname, mobile, purpose, vehiclenumber, email, "
                + "address, persontomeet, flatnumber, visitortype, "
                + "registration_source, visitor_status) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection con = getConnection()) {

            con.setAutoCommit(false);

            try (PreparedStatement ps = con.prepareStatement(query)) {

                for (String visitorName : visitorNames) {

                    if (visitorName == null || visitorName.trim().isEmpty()) {
                        throw new SQLException("Visitor name cannot be empty.");
                    }

                    ps.setString(1, visitorName.trim());
                    ps.setString(2, mobile);
                    ps.setString(3, purpose);
                    ps.setString(4, vehiclenumber);
                    ps.setString(5, email);
                    ps.setString(6, address);
                    ps.setString(7, persontomeet);
                    ps.setString(8, flatnumber);
                    ps.setString(9, visitortype);
                    ps.setString(10, registrationSource);
                    ps.setString(11, "WAITING_APPROVAL");

                    ps.addBatch();
                }

                ps.executeBatch();
                con.commit();

            } catch (SQLException e) {

                con.rollback();
                throw e;

            } finally {
                con.setAutoCommit(true);
            }
        }
    }

    public static int totalNumberofvisitors() throws SQLException {

        int totalcount = 0;

        String query = "SELECT COUNT(*) AS totalcount FROM visitors";

        try (Connection con = getConnection();
                PreparedStatement p = con.prepareStatement(query);
                ResultSet rs = p.executeQuery()) {

            if (rs.next()) {
                totalcount = rs.getInt("totalcount");
            }
        }
        return totalcount;
    }
    public static int totalNumberofvisitorstodays() throws SQLException {

    int totalcount = 0;

    String query = "SELECT COUNT(*) AS totalcount FROM visitors where createdat >= CurDate() AND createdat < Curdate() + interval 1 DAY;";

    try (Connection con = getConnection();
         PreparedStatement p = con.prepareStatement(query);
         ResultSet rs = p.executeQuery()) {

        if (rs.next()) {
            totalcount = rs.getInt("totalcount");
        }
    }
    return totalcount;
}
    public static int totalNumberofvisitorsapprovedToday() throws SQLException {

    int totalcount = 0;

    String query = "SELECT COUNT(*) AS totalcount FROM visitors where createdat >= CurDate() AND createdat < Curdate() + interval 1 DAY  AND visitor_status = 'APPROVED';";

    try (Connection con = getConnection();
         PreparedStatement p = con.prepareStatement(query);
         ResultSet rs = p.executeQuery()) {

        if (rs.next()) {
            totalcount = rs.getInt("totalcount");
        }
    }
    return totalcount;
}
public static int totalNumberofvisitorsPending() throws SQLException {
    String query = "SELECT COUNT(*) FROM visitors WHERE visitor_status = 'WAITING_APPROVAL'";
    try (Connection con = getConnection();
         PreparedStatement p = con.prepareStatement(query);
         ResultSet rs = p.executeQuery()) {
        return rs.next() ? rs.getInt(1) : 0;
    }
}
public static int totalNumberofvisitorsrejectedToday() throws SQLException {

    int totalcount = 0;

    String query = "SELECT COUNT(*) AS totalcount FROM visitors where createdat >= CurDate() AND createdat < Curdate() + interval 1 DAY  AND visitor_status = 'REJECTED';";

    try (Connection con = getConnection();
         PreparedStatement p = con.prepareStatement(query);
         ResultSet rs = p.executeQuery()) {

        if (rs.next()) {
            totalcount = rs.getInt("totalcount");
        }
    }
    return totalcount;
}
public static ArrayList<Visitors> DisplayApprovedUsers() throws SQLException {
    String query = "SELECT visitorid, visitorname, mobile, persontomeet, flatnumber, "
                 + "createdat, visitor_status, purpose, visitortype "
                 + "FROM visitors WHERE visitor_status = 'APPROVED'";
    ArrayList<Visitors> list = new ArrayList<>();

    try (Connection con = getConnection();
         PreparedStatement p = con.prepareStatement(query);
         ResultSet rs = p.executeQuery()) {

        while (rs.next()) {
            Visitors v = new Visitors();
            v.setVisitorid(rs.getInt("visitorid"));
            v.setVisitorname(rs.getString("visitorname"));
            v.setMobile(rs.getString("mobile"));
            v.setPersontomeet(rs.getString("persontomeet"));
            v.setFlatnumber(rs.getString("flatnumber"));
            v.setPurpose(rs.getString("purpose"));
            v.setVisitortype(rs.getString("visitortype"));
            v.setCreatedat(rs.getString("createdat"));
            v.setVisitor_status(rs.getString("visitor_status"));
            list.add(v);
        }
    }
    return list;
}

}