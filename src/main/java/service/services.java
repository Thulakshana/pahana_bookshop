package service;

import java.io.File;
import java.io.FileWriter;
import java.io.PrintWriter;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.Properties;

import javax.mail.*;
import javax.mail.internet.*;
import javax.activation.*;

import javax.mail.Authenticator;
import javax.mail.PasswordAuthentication;
import javax.mail.Session;

import controller.database;
import model.book;
import model.user;

public class services {
    public void adduser(user cus) {
        try {
            String query = "INSERT INTO user (userid, name, address, tel, email, password) VALUES ('" 
                    + cus.getUserid() + "','" 
                    + cus.getName() + "','" 
                    + cus.getAddress() + "','" 
                    + cus.getTel() + "','" 
                    + cus.getEmail() + "','" 
                    + cus.getPassword() + "')";

            Statement statement = database.getconnection().createStatement();
            statement.executeUpdate(query);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
//***************************************************************************************************
    public void addbook(book bk) {
        try {
            String query = "INSERT INTO book(bookid,title,author,publisher,category,edition,language,description,image,price) VALUES ('" 
                    + bk.getBookid() + "','" + bk.getTitle() + "','" + bk.getAuthor() + "','" + bk.getPublisher() + "','" 
                    + bk.getCategory() + "','" + bk.getEdition() + "','" + bk.getLanguage() + "','" 
                    + bk.getDescription() + "','" + bk.getImage() + "','" + bk.getPrice() + "');";
            Statement statement = database.getconnection().createStatement();
            statement.executeUpdate(query);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
//******************************************************************************************************
    public boolean login(user cus) {
        try {
            String query = "SELECT * FROM user WHERE name='" + cus.getName() + "' AND password='" + cus.getPassword() + "'";
            Statement st = database.getconnection().createStatement();
            ResultSet rs = st.executeQuery(query);
            if (rs.next()) {
                return true;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
///*****************************************************************************************************************
    public List<book> getAllBooks() {
        List<book> books = new ArrayList<>();
        try {
            String query = "SELECT * FROM book";
            Statement stmt = database.getconnection().createStatement();
            ResultSet rs = stmt.executeQuery(query);

            while (rs.next()) {
                book bk = new book();
                bk.setBookid(rs.getInt("bookid"));
                bk.setTitle(rs.getString("title"));
                bk.setAuthor(rs.getString("author"));
                bk.setPublisher(rs.getString("publisher"));
                bk.setCategory(rs.getString("category"));
                bk.setEdition(rs.getString("edition"));
                bk.setLanguage(rs.getString("language"));
                bk.setDescription(rs.getString("description"));
                bk.setImage(rs.getString("image"));
                bk.setPrice(rs.getInt("price"));
                books.add(bk);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return books;
    }
//*****************************************************************************************************************
    public void deleteBook(int bookid) {
        try {
            String query = "DELETE FROM book WHERE bookid=" + bookid;
            Statement stmt = database.getconnection().createStatement();
            stmt.executeUpdate(query);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
//********************************************************************************************************
    public class BillingService {

        public String generateBillAndSave(int bookid, String title, int count, int total) {
            String filePath = null;
            try {
                File folder = new File("C:/temp/");
                if (!folder.exists()) folder.mkdirs();

                try (Connection con = database.getconnection();
                     PreparedStatement ps = con.prepareStatement(
                             "INSERT INTO bill (bookid, title, quantity, unit_price, total_price) VALUES (?, ?, ?, ?, ?)")) {
                    ps.setInt(1, bookid);
                    ps.setString(2, title);
                    ps.setInt(3, count);
                    ps.setBigDecimal(4, new java.math.BigDecimal(total / count));
                    ps.setBigDecimal(5, new java.math.BigDecimal(total));
                    ps.executeUpdate();
                }

                filePath = "C:/temp/bill_" + bookid + "_" + System.currentTimeMillis() + ".txt";
                try (PrintWriter pw = new PrintWriter(new FileWriter(filePath))) {
                    pw.println("========= Book Store Bill =========");
                    pw.println("Book ID     : " + bookid);
                    pw.println("Book Title  : " + title);
                    pw.println("Quantity    : " + count);
                    pw.println("Unit Price  : Rs." + (total / count));
                    pw.println("Total Price : Rs." + total);
                    pw.println("===================================");
                }

            } catch (Exception e) {
                e.printStackTrace();
                return null;
            }
            return filePath;
        }

        public boolean sendBillByEmail(String toEmail, String subject, String messageBody, String attachmentPath) {
            final String fromEmail = "thulakshanadissanayake13@gmail.com";
            final String password = "jfxbscdyfvpbduae";

            try {
                Properties props = new Properties();
                props.put("mail.smtp.host", "smtp.gmail.com");
                props.put("mail.smtp.port", "587");
                props.put("mail.smtp.auth", "true");
                props.put("mail.smtp.starttls.enable", "true");

                Session session = Session.getInstance(props, new Authenticator() {
                    @Override
                    protected PasswordAuthentication getPasswordAuthentication() {
                        return new PasswordAuthentication(fromEmail, password);
                    }
                });

                Message msg = new MimeMessage(session);
                msg.setFrom(new InternetAddress(fromEmail));
                msg.setRecipients(Message.RecipientType.TO, InternetAddress.parse(toEmail));
                msg.setSubject(subject);

                MimeBodyPart bodyPart = new MimeBodyPart();
                bodyPart.setText(messageBody);

                MimeBodyPart attachmentPart = new MimeBodyPart();
                attachmentPart.attachFile(new File(attachmentPath));

                Multipart multipart = new MimeMultipart();
                multipart.addBodyPart(bodyPart);
                multipart.addBodyPart(attachmentPart);

                msg.setContent(multipart);

                Transport.send(msg);
                return true;

            } catch (Exception e) {
                e.printStackTrace();
                return false;
            }
        }
    }
//***************************************************************************************************************
    public List<user> getAllUsers() {
        List<user> list = new ArrayList<>();
        String query = "SELECT * FROM user";
        try (Statement st = database.getconnection().createStatement();
             ResultSet rs = st.executeQuery(query)) {
            while (rs.next()) {
                user u = new user();
                u.setUserid(rs.getInt("userid"));
                u.setName(rs.getString("name"));
                u.setAddress(rs.getString("address"));
                u.setTel(rs.getInt("tel"));
                u.setEmail(rs.getString("email"));
                u.setPassword(rs.getString("password"));
                list.add(u);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public void deleteUser(int userid) {
        String query = "DELETE FROM user WHERE userid = ?";
        try (PreparedStatement ps = database.getconnection().prepareStatement(query)) {
            ps.setInt(1, userid);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
//*************************************************************************************************
    public void updatebook(book bk) {
        try {
            String query = "UPDATE book SET title='" + bk.getTitle() + "', author='" + bk.getAuthor() +
                    "', publisher='" + bk.getPublisher() + "', category='" + bk.getCategory() +
                    "', edition='" + bk.getEdition() + "', language='" + bk.getLanguage() +
                    "', description='" + bk.getDescription() + "', image='" + bk.getImage() +
                    "', price='" + bk.getPrice() + "' WHERE bookid='" + bk.getBookid() + "';";

            Statement statement = database.getconnection().createStatement();
            statement.executeUpdate(query);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
//**********************************************************************************************
    public List<book> getAllBook() {
        List<book> books = new ArrayList<>();
        try {
            String query = "SELECT * FROM book";
            Statement statement = database.getconnection().createStatement();
            ResultSet rs = statement.executeQuery(query);

            while (rs.next()) {
                book bk = new book();
                bk.setBookid(rs.getInt("bookid"));
                bk.setTitle(rs.getString("title"));
                bk.setAuthor(rs.getString("author"));
                bk.setPublisher(rs.getString("publisher"));
                bk.setCategory(rs.getString("category"));
                bk.setEdition(rs.getString("edition"));
                bk.setLanguage(rs.getString("language"));
                bk.setDescription(rs.getString("description"));
                bk.setImage(rs.getString("image"));
                bk.setPrice(rs.getInt("price"));
                books.add(bk);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return books;
    }
    //************************************************************************************************************************
   

    

    public class LoginService {
        public boolean validateUser(String username, String password) {
            return "admin".equals(username) && "admin".equals(password);
        }
    }


}
