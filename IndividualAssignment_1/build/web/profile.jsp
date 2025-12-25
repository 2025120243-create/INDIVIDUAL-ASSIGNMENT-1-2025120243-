<%@page import="model.ProfileBean"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Profile Created</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f0f2f5; margin: 0; padding: 20px; }
        .container { max-width: 600px; margin: 0 auto; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        h1 { text-align: center; color: #333; }
        .info-group { margin-bottom: 15px; border-bottom: 1px solid #eee; padding-bottom: 10px; }
        .label { font-weight: bold; color: #555; display: block; }
        .value { color: #333; font-size: 16px; margin-top: 5px; }
        .btn-container { margin-top: 25px; display: flex; gap: 10px; }
        .button { background-color: #4CAF50; color: white; padding: 12px; text-decoration: none; border-radius: 5px; text-align: center; flex: 1; display: inline-block; font-weight: bold; }
        .secondary-btn { background-color: #2196F3; }
        .secondary-btn:hover { background-color: #1e88e5; }
    </style>
</head>
<body>
    <div class="container">
        <h1>Profile Saved Successfully!</h1>
        <% 
            ProfileBean pb = (ProfileBean) request.getAttribute("userProfile"); 
            if(pb != null) {
        %>
            <div class="info-group">
                <span class="label">Full Name:</span>
                <div class="value"><%= pb.getName() %></div>
            </div>
            <div class="info-group">
                <span class="label">Student ID:</span>
                <div class="value"><%= pb.getStudentID() %></div>
            </div>
            <div class="info-group">
                <span class="label">Program:</span>
                <div class="value"><%= pb.getProgram() %></div>
            </div>
            <div class="info-group">
                <span class="label">Email:</span>
                <div class="value"><%= pb.getEmail() %></div>
            </div>
            <div class="info-group">
                <span class="label">Hobbies:</span>
                <div class="value"><%= pb.getHobbies() %></div>
            </div>
            <div class="info-group">
                <span class="label">Introduction:</span>
                <div class="value"><%= pb.getIntro() %></div>
            </div>
        <% } %>
        
        <div class="btn-container">
            <a href="index.html" class="button">Add New Profile</a>
            <a href="viewProfiles.jsp" class="button secondary-btn">View All Profiles</a>
        </div>
    </div>
</body>
</html>