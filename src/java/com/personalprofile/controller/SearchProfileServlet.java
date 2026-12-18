
package com.personalprofile.controller;

import com.personalprofile.database.DBConnection;
import com.personalprofile.model.ProfileBean;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/SearchProfileServlet")
public class SearchProfileServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String search = request.getParameter("search");

        ArrayList<ProfileBean> profileList =
                new ArrayList<ProfileBean>();

        String sql = "SELECT * FROM profiles "
                + "WHERE name LIKE ? OR studentID LIKE ?";

        try {

            Connection con = DBConnection.getConnection();

            if (con == null) {
                throw new SQLException("Database connection failed.");
            }

            try (Connection connection = con;
                 PreparedStatement ps = connection.prepareStatement(sql)) {

                ps.setString(1, "%" + search + "%");
                ps.setString(2, "%" + search + "%");

                try (ResultSet rs = ps.executeQuery()) {

                    while (rs.next()) {

                        ProfileBean profile = new ProfileBean();

                        profile.setId(rs.getInt("id"));
                        profile.setName(rs.getString("name"));
                        profile.setStudentID(rs.getString("studentID"));
                        profile.setProgram(rs.getString("program"));
                        profile.setEmail(rs.getString("email"));
                        profile.setPhone(rs.getString("phone"));
                        profile.setAddress(rs.getString("address"));
                        profile.setHobbies(rs.getString("hobbies"));
                        profile.setIntroduction(rs.getString("introduction"));

                        profileList.add(profile);
                    }
                }
            }

            request.setAttribute("profileList", profileList);

            request.getRequestDispatcher("/searchResults.jsp")
                    .forward(request, response);

        } catch (SQLException e) {

            throw new ServletException(
                    "Unable to search profile.", e
            );
        }
    }
}
