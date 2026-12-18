
<%@page import="java.util.ArrayList"%>
<%@page import="com.personalprofile.model.ProfileBean"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    ArrayList<ProfileBean> profileList =
        (ArrayList<ProfileBean>) request.getAttribute("profileList");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Search Results</title>

    <link rel="stylesheet" href="css/style.css">

    <style>
        .container {
            max-width: 1100px;
        }

        h1 {
            margin-bottom: 25px;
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

        /* Message */
        .message {
            text-align: center;
            padding: 20px;
            color: #806D65;
        }

        /* Back Buttons */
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
    </style>
</head>

<body>

    <div class="container">

        <h1>🌸 Search Results</h1>

        <p class="description">
            Profiles matching your search.
        </p>

        <div class="table-container">

            <% if (profileList != null && !profileList.isEmpty()) { %>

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

                <% for (ProfileBean profile : profileList) { %>

                <tr>
                    <td><%= profile.getId() %></td>
                    <td><%= profile.getName() %></td>
                    <td><%= profile.getStudentID() %></td>
                    <td><%= profile.getProgram() %></td>
                    <td><%= profile.getEmail() %></td>
                    <td><%= profile.getPhone() %></td>
                    <td><%= profile.getAddress() %></td>
                    <td><%= profile.getHobbies() %></td>
                    <td><%= profile.getIntroduction() %></td>
                </tr>

                <% } %>

            </table>

            <% } else { %>

            <table>
                <tr>
                    <td colspan="9" class="message">
                        No profile found.
                    </td>
                </tr>
            </table>

            <% } %>

        </div>

        <br>

        <a href="viewProfiles.jsp" class="show-all">
            View All Profiles
        </a>

        <a href="index.html" class="back-button">
            Back to Form
        </a>

    </div>

</body>
</html>
