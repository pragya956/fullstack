package newpackage;

import dao.Database;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

/**
 * Author: Pragya Karnean
 */
public class CheckUser {

    private final String inputUserId;
    private final String inputUserName;

    // Constructor to receive input from JSP
    public CheckUser(String inputUserId, String inputUserName) {
        this.inputUserId = inputUserId;
        this.inputUserName = inputUserName;
    }

    // Method to validate user and return a result string (can be modified as needed)
    public String checkUserInDatabase() {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        String result;

        try {
            conn = Database.getConnection();
            if (conn != null) {
                String query = "SELECT password, user_ID, User_name FROM log_in WHERE user_ID = ? AND User_name = ?";
                pstmt = conn.prepareStatement(query);
                pstmt.setString(1, inputUserId);
                pstmt.setString(2, inputUserName);

                rs = pstmt.executeQuery();

                if (rs.next()) {
                    String password = rs.getString("password");
                    String userId = rs.getString("user_ID");
                    String userName = rs.getString("User_name");

                    result = "User found:<br>User ID: " + userId +
                             "<br>User Name: " + userName +
                             "<br>Password: " + password;
                } else {
                    result = "No matching user found.";
                }
            } else {
                result = "Connection failed.";
            }
        } catch (Exception e) {
            result = "Error occurred: " + e.getMessage();
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception e) {}
            try { if (pstmt != null) pstmt.close(); } catch (Exception e) {}
            Database.close(conn);
        }

        return result;
    }
}

