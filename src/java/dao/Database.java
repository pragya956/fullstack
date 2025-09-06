/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 *
 * @author Pragya Karnean
 */
public class Database {

    public static Connection getConnection() {
        Connection conn = null;
        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            conn = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE", "system", "system");
        } catch (Exception e) {
            System.out.println(e.getMessage());
        } finally {
            return conn;
        }
    }

    public static void close(Connection conn) {
        try {
            conn.close();
        } catch (Exception e) {

        }
    }

    public static void main(String args[]) {
        try {
            Connection conn = dao.Database.getConnection();
            System.out.println(conn);
            PreparedStatement ps = conn.prepareStatement("select * from log_in");
            ResultSet rs = ps.executeQuery();
            while(rs.next()){
            System.out.println(rs.getString(1)+"===="+rs.getString(2)+"===="+rs.getString(3));
            }
            
        } catch (SQLException ex) {
            Logger.getLogger(Database.class.getName()).log(Level.SEVERE, null, ex);
        }
        
    }
}
