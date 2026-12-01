package org.example;

import java.sql.*;
import java.util.Scanner;

public class demoJDBCconnection {

    public static void main(String[] args) {

        String url = "jdbc:mysql://localhost:3306/qadbt";
        String user = "root";

        Scanner sc = new Scanner(System.in);

        System.out.print("Enter MySQL password: ");
        String password = sc.nextLine();

        try(
                Connection con = DriverManager.getConnection(url, user, password);
                Statement s = con.createStatement();
                ResultSet rs = s.executeQuery("SELECT * FROM gitcredentials")
        )
        {

            System.out.println("Database connected successfully!");

            while (rs.next())
            {
                System.out.println("ID: " + rs.getInt("id"));
                System.out.println("Name: " + rs.getString("name"));
                System.out.println("Username: " + rs.getString("username"));
                System.out.println("Password: ********");
                System.out.println("--------------------");
            }

            System.out.println("TEST PASSED: Data retrieved successfully");

        }
        catch (SQLException e)
        {
            System.out.println("Database Error: " + e.getMessage());
        }
    }
}