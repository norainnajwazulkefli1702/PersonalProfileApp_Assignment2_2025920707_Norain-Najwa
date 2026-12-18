
package com.personalprofile.controller;

import com.personalprofile.model.ProfileBean;
import com.personalprofile.database.DBConnection;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ProfileServlet")
public class ProfileServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        // Get data from HTML form
        String name = request.getParameter("name");
        String studentID = request.getParameter("studentID");
        String program = request.getParameter("program");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");

        // Get multiple hobbies
        String[] selectedHobbies = request.getParameterValues("hobbies");

        String hobbies = "";

        if (selectedHobbies != null) {
            for (int i = 0; i < selectedHobbies.length; i++) {
                if (i > 0) {
                    hobbies = hobbies + ", ";
                }

                hobbies = hobbies + selectedHobbies[i];
            }
        }

        String introduction = request.getParameter("introduction");

        // Create ProfileBean object
        ProfileBean profile = new ProfileBean();

        profile.setName(name);
        profile.setStudentID(studentID);
        profile.setProgram(program);
        profile.setEmail(email);
        profile.setPhone(phone);
        profile.setAddress(address);
        profile.setHobbies(hobbies);
        profile.setIntroduction(introduction);

        // Insert profile into database
        String sql = "INSERT INTO profiles "
                + "(name, studentID, program, email, phone, address, hobbies, introduction) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        try {
            Connection connection = DBConnection.getConnection();

            if (connection == null) {
                throw new ServletException("Database connection failed.");
            }

            try (Connection con = connection;
                 PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setString(1, profile.getName());
                ps.setString(2, profile.getStudentID());
                ps.setString(3, profile.getProgram());
                ps.setString(4, profile.getEmail());
                ps.setString(5, profile.getPhone());
                ps.setString(6, profile.getAddress());
                ps.setString(7, profile.getHobbies());
                ps.setString(8, profile.getIntroduction());

                ps.executeUpdate();
            }

            // Pass data to JSP page
            request.setAttribute("name", profile.getName());
            request.setAttribute("studentID", profile.getStudentID());
            request.setAttribute("program", profile.getProgram());
            request.setAttribute("email", profile.getEmail());
            request.setAttribute("phone", profile.getPhone());
            request.setAttribute("address", profile.getAddress());
            request.setAttribute("hobbies", profile.getHobbies());
            request.setAttribute("introduction", profile.getIntroduction());

            // Forward to JSP page
            request.getRequestDispatcher("/Profile.jsp")
                    .forward(request, response);

        } catch (SQLException e) {
            throw new ServletException("Unable to save profile into database.", e);
        }
    }
}