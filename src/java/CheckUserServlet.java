/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.*;

@MultipartConfig(maxFileSize = 16177215)  // 16MB
public class CheckUserServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String userid = request.getParameter("userid");
        String username = request.getParameter("username");
        String location = request.getParameter("location");
        Part imagePart = request.getPart("image");

        InputStream imageStream = null;
        if (imagePart != null) {
            imageStream = imagePart.getInputStream();
        }

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            try (Connection conn = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "your_user", "your_password")) {
                String sql = "INSERT INTO users (userid, username, location, image) VALUES (?, ?, ?, ?)";
                try (PreparedStatement stmt = conn.prepareStatement(sql)) {
                    stmt.setString(1, userid);
                    stmt.setString(2, username);
                    stmt.setString(3, location);
                    if (imageStream != null) {
                        stmt.setBlob(4, imageStream);
                    }
                    
                    int row = stmt.executeUpdate();
                    if (row > 0) {
                        response.sendRedirect("display.jsp");
                    } else {
                        response.getWriter().println("Failed to insert data.");
                    }
                }
            }
        } catch (ClassNotFoundException | SQLException | IOException e) {
            response.getWriter().println("Database error: " + e.getMessage());
        }
    }
}
