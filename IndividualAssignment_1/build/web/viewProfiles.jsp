<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>All Profiles</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f0f2f5; margin: 0; padding: 20px; }
        .container { max-width: 900px; margin: 0 auto; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        h1 { text-align: center; color: #333; }
        .search-box { margin-bottom: 20px; display: flex; gap: 10px; }
        input[type="text"] { flex: 1; padding: 10px; border: 1px solid #ddd; border-radius: 5px; }
        .btn-search { padding: 10px 20px; background-color: #4CAF50; color: white; border: none; border-radius: 5px; cursor: pointer; }
        .btn-clear { padding: 10px 20px; background-color: #f44336; color: white; text-decoration: none; border-radius: 5px; text-align: center; }
        table { width: 100%; border-collapse: collapse; margin-top: 10px; }
        th { background-color: #4CAF50; color: white; padding: 12px; text-align: left; }
        td { padding: 10px; border: 1px solid #ddd; color: #333; }
        tr:nth-child(even) { background-color: #f9f9f9; }
        .back-btn { background-color: #555; color: white; padding: 10px 20px; text-decoration: none; border-radius: 5px; display: inline-block; margin-top: 20px; }
    </style>
</head>
<body>
    <div class="container">
        <h1>All Registered Profiles</h1>
        
        <form class="search-box" method="GET" action="viewProfiles.jsp">
            <input type="text" name="search" placeholder="Search by name or student ID..." value="<%= (request.getParameter("search") != null) ? request.getParameter("search") : "" %>">
            <button type="submit" class="btn-search">Search</button>
            <a href="viewProfiles.jsp" class="btn-clear">Clear</a>
        </form>

        <table>
            <thead>
                <tr>
                    <th>Student ID</th>
                    <th>Full Name</th>
                    <th>Program</th>
                    <th>Email</th>
                </tr>
            </thead>
            <tbody>
                <%
                    String s = request.getParameter("search");
                    String query = (s != null && !s.trim().isEmpty()) 
                        ? "SELECT * FROM profile WHERE name LIKE '%"+s+"%' OR studentID LIKE '%"+s+"%'" 
                        : "SELECT * FROM profile";
                    
                    try {
                        Class.forName("org.apache.derby.jdbc.ClientDriver");
                        Connection conn = DriverManager.getConnection("jdbc:derby://localhost:1527/student_profiles", "app", "app");
                        Statement st = conn.createStatement();
                        ResultSet rs = st.executeQuery(query);
                        
                        boolean hasData = false;
                        while(rs.next()){
                            hasData = true;
                %>
                <tr>
                    <td><%= rs.getString("studentID") %></td>
                    <td><%= rs.getString("name") %></td>
                    <td><%= rs.getString("program") %></td>
                    <td><%= rs.getString("email") %></td>
                </tr>
                <% 
                        }
                        if(!hasData) {
                            out.print("<tr><td colspan='4' style='text-align:center;'>No profiles found.</td></tr>");
                        }
                        conn.close(); 
                    } catch(Exception e) {
                        out.print("<tr><td colspan='4'>Error: " + e.getMessage() + "</td></tr>");
                    } 
                %>
            </tbody>
        </table>
        <a href="index.html" class="back-btn">Back to Form</a>
    </div>
</body>
</html>