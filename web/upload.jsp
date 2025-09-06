<%@ page import="java.io.*, java.sql.*, java.util.*, javax.servlet.http.*, javax.servlet.*, org.apache.commons.fileupload.*, org.apache.commons.fileupload.disk.*, org.apache.commons.fileupload.servlet.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<html>
<head><title>Upload User Info</title></head>
<body>

<%
String uid = "", uname = "", lat = "", lon = "";
byte[] imageBytes = null;

boolean isMultipart = ServletFileUpload.isMultipartContent(request);
if (!isMultipart) {
%>
    <h3 style='color:red;'>❌ Error: Form must have enctype="multipart/form-data".</h3>
<%
    return;
}

DiskFileItemFactory factory = new DiskFileItemFactory();
ServletFileUpload upload = new ServletFileUpload(factory);
List<FileItem> formItems = null;

try {
    formItems = upload.parseRequest(request);
} catch (FileUploadException e) {
    out.println("<p style='color:red;'>❌ FileUploadException: " + e.getMessage() + "</p>");
}

if (formItems != null && formItems.size() > 0) {
    Iterator<FileItem> iter = formItems.iterator();
    while (iter.hasNext()) {
        FileItem item = iter.next();
        if (item.isFormField()) {
            String fieldName = item.getFieldName();
            String fieldValue = item.getString("UTF-8");
            if ("uid".equals(fieldName)) uid = fieldValue;
            else if ("uname".equals(fieldName)) uname = fieldValue;
            else if ("lat".equals(fieldName)) lat = fieldValue;
            else if ("lon".equals(fieldName)) lon = fieldValue;
        } else if ("image".equals(item.getFieldName())) {
            InputStream is = null;
            ByteArrayOutputStream buffer = null;
            try {
                is = item.getInputStream();
                buffer = new ByteArrayOutputStream();
                int nRead;
                byte[] data = new byte[4096];
                while ((nRead = is.read(data, 0, data.length)) != -1) {
                    buffer.write(data, 0, nRead);
                }
                buffer.flush();
                imageBytes = buffer.toByteArray();
            } catch (IOException e) {
                out.println("<p style='color:red;'>❌ Image Read Error: " + e.getMessage() + "</p>");
            } finally {
                if (is != null) try { is.close(); } catch (IOException ignore) {}
                if (buffer != null) try { buffer.close(); } catch (IOException ignore) {}
            }
        }
    }

    Connection conn = null;
    PreparedStatement ps = null;

    try {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        conn = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "system");

        String sql = "INSERT INTO user_logs (sno, user_id, user_name, latitude, longitude, photo) " +
                     "VALUES (user_logs_seq.NEXTVAL, ?, ?, ?, ?, ?)";

        ps = conn.prepareStatement(sql);
        ps.setString(1, uid);
        ps.setString(2, uname);
        ps.setString(3, lat);
        ps.setString(4, lon);
        ps.setBytes(5, imageBytes);

        int rows = ps.executeUpdate();

        if (rows > 0) {
%>
            <h3 style='color:green;'>✅ Data and image uploaded successfully!</h3>
            <a href='ViewServlet'>View All Users</a>
<%
        } else {
%>
            <h3 style='color:red;'>❌ Upload failed.</h3>
<%
        }

    } catch (ClassNotFoundException e) {
        out.println("<p style='color:red;'>❌ JDBC Driver Error: " + e.getMessage() + "</p>");
    } catch (SQLException e) {
        out.println("<p style='color:red;'>❌ SQL Error: " + e.getMessage() + "</p>");
    } finally {
        if (ps != null) try { ps.close(); } catch (SQLException ignore) {}
        if (conn != null) try { conn.close(); } catch (SQLException ignore) {}
    }
}
%>

</body>
</html>
