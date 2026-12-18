
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page import="com.personalprofile.database.DBConnection"%>

<%
    Connection conn = null;
    Statement stmt = null;
    ResultSet rs = null;
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>View All Profiles</title>

    <link rel="stylesheet" href="css/style.css">

    <style>
        .container {
            max-width: 1100px;
        }

        h1 {
            margin-bottom: 25px;
        }

        /* Search Form */
        .search-form {
            margin: 20px 0;
        }

        .search-form input {
            width: 100%;
            box-sizing: border-box;
            padding: 12px;
            border: 1px solid #D8B6A4;
            border-radius: 8px;
            font-size: 14px;
        }

        .search-button-container {
            text-align: center;
            margin-top: 15px;
        }

        #searchProfileForm button#searchButton {
            display: inline-block;
            box-sizing: border-box;
            width: 130px !important;
            min-width: 130px;
            max-width: 130px;
            margin: 0;
            padding: 12px 20px;
            background-color: #B76E79;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 15px;
            font-weight: bold;
            cursor: pointer;
        }

        #searchProfileForm button#searchButton:hover {
            background-color: #96545F;
        }

        .show-all {
            display: inline-block;
            padding: 12px 20px;
            background-color: #806D65;
            color: white;
            text-decoration: none;
            border-radius: 8px;
        }

        .show-all:hover {
            background-color: #66544D;
        }

        /* Table */
        .table-container {
            width: 100%;
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background-color: white;
            font-size: 13px;
        }

        th {
            background-color: #B76E79;
            color: white;
            padding: 12px;
            text-align: left;
        }

        td {
            padding: 12px;
            border-bottom: 1px solid #E3D5D0;
            color: #5C4033;
        }

        tr:nth-child(even) {
            background-color: #FFF0F4;
        }

        tr:hover {
            background-color: #FFE4EC;
        }

        /* Back Button */
        .back-button {
            display: inline-block;
            margin-top: 25px;
            padding: 12px 20px;
            background-color: #B76E79;
            color: white;
            text-decoration: none;
            border-radius: 8px;
        }

        .back-button:hover {
            background-color: #96545F;
        }

        .message {
            text-align: center;
            padding: 20px;
            color: #806D65;
        }
    </style>
</head>

<body>

    <div class="container">

        <h1>🌸 All Student Profiles</h1>

        <p class="description">
            List of all profiles saved in the database.
        </p>

        <!-- Search Profile -->
        <form action="SearchProfileServlet" method="GET"
              class="search-form" id="searchProfileForm">

            <input type="text" name="search"
                   placeholder="Enter Name or Student ID"
                   required>

            <div class="search-button-container">
                <button type="submit" id="searchButton">
                    Search
                </button>
            </div>

        </form>

        <!-- Show All Profiles -->
        <a href="viewProfiles.jsp" class="show-all">
            Show All Profiles
        </a>

        <br><br>

        <!-- Profile Table -->
        <div class="table-container">

            <table>

                <tr>
                    <th>ID</th>
                    <th>Full Name</th>
                    <th>Student ID</th>
                    <th>Program</th>
                    <th>Email</th>
                    <th>Phone</th>
                    <th>Address</th>
                    <th>Hobbies</th>
                    <th>Introduction</th>
                </tr>

                <%
                    try {

                        conn = DBConnection.getConnection();

                        if (conn == null) {
                            throw new SQLException("Database connection failed.");
                        }

                        stmt = conn.createStatement();

                        rs = stmt.executeQuery(
                            "SELECT * FROM profiles ORDER BY id DESC"
                        );

                        boolean hasRecords = false;

                        while (rs.next()) {

                            hasRecords = true;
                %>

                <tr>
                    <td><%= rs.getInt("id") %></td>
                    <td><%= rs.getString("name") %></td>
                    <td><%= rs.getString("studentID") %></td>
                    <td><%= rs.getString("program") %></td>
                    <td><%= rs.getString("email") %></td>
                    <td><%= rs.getString("phone") %></td>
                    <td><%= rs.getString("address") %></td>
                    <td><%= rs.getString("hobbies") %></td>
                    <td><%= rs.getString("introduction") %></td>
                </tr>

                <%
                        }

                        if (!hasRecords) {
                %>

                <tr>
                    <td colspan="9" class="message">
                        No profiles found in the database.
                    </td>
                </tr>

                <%
                        }

                    } catch (Exception e) {
                %>

                <tr>
                    <td colspan="9" class="message">
                        Error: <%= e.getMessage() %>
                    </td>
                </tr>

                <%
                    } finally {

                        try {
                            if (rs != null) {
                                rs.close();
                            }

                            if (stmt != null) {
                                stmt.close();
                            }

                            if (conn != null) {
                                conn.close();
                            }

                        } catch (SQLException e) {
                            e.printStackTrace();
                        }
                    }
                %>

            </table>

        </div>

        <a href="index.html" class="back-button">
            Back to Form
        </a>

    </div>

</body>
</html>
