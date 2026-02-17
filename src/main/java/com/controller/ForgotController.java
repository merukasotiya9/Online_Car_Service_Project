package com.controller;

import java.io.IOException;
import java.util.Properties;
import java.util.Random;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.Dao.ForgotDao;
import com.model.CdataModel;

import jakarta.mail.Authenticator;
import jakarta.mail.Message;
import jakarta.mail.PasswordAuthentication;
import jakarta.mail.Session;
import jakarta.mail.Transport;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.internet.MimeMessage;

@WebServlet("/ForgotController")
public class ForgotController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public ForgotController() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Optional: Redirect to forgotPassword.jsp if accessed via GET
        response.sendRedirect("forgotPassword.jsp");
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if (action.equalsIgnoreCase("forgotPassword")) {
            String email = request.getParameter("email");

            ForgotDao fdao = new ForgotDao();
            CdataModel fp = fdao.checkEmail(email);
            System.out.println(fp);

            if (fp == null) {
                request.setAttribute("InvalidEmail", "Email Address Not Valid..");
                request.getRequestDispatcher("forgotPassword.jsp").forward(request, response);
                return;
            }

            String emailid = fp.getEmail();
            String Username = fp.getFirstname() + " " + fp.getLastname();

            // Gmail App Password
            final String Senderid = "bharwadmk22@gmail.com";
            final String password = "gftrejxiiueqtsnq"; // **App Password**

            // Generate 6-digit OTP
            Random rand = new Random();
            int otp = rand.nextInt(900000) + 100000;
            System.out.println("Generated OTP: " + otp);

            // SMTP Properties
            Properties props = new Properties();
            props.put("mail.smtp.host", "smtp.gmail.com");
            props.put("mail.smtp.port", "587");
            props.put("mail.smtp.auth", "true");
            props.put("mail.smtp.starttls.enable", "true");
            props.put("mail.smtp.ssl.protocols", "TLSv1.2");
            props.put("mail.smtp.ssl.trust", "*");
            props.put("mail.debug", "true");

            Session session = Session.getInstance(props, new Authenticator() {
                protected PasswordAuthentication getPasswordAuthentication() {
                    return new PasswordAuthentication(Senderid, password);
                }
            });

            try {
                Message msg = new MimeMessage(session);
                msg.setFrom(new InternetAddress(Senderid, "Car Service App"));
                msg.setRecipients(Message.RecipientType.TO, InternetAddress.parse(emailid));
                msg.setSubject("Your OTP Code");
                msg.setText("Hello " + Username + ",\n\nYour OTP is: " + otp + "\n\nIt is valid for 10 minutes.");

                Transport.send(msg);

                // Set OTP and UserData in session
                HttpSession otpsession = request.getSession();
                otpsession.setAttribute("otp", otp);
                otpsession.setMaxInactiveInterval(10 * 60); // 10 minutes
                otpsession.setAttribute("UserData", fp);

                // Forward to OTP input page
                request.getRequestDispatcher("SendOTP.jsp").forward(request, response);

            } catch (Exception e) {
                e.printStackTrace();
                request.setAttribute("SendOtpError", "OTP could not be sent. Please try again.");
                request.getRequestDispatcher("forgotPassword.jsp").forward(request, response);
            }
        }
        else if (action.equalsIgnoreCase("verify")) {
        	HttpSession session = request.getSession(false);
			String G_OTP = String.valueOf(session.getAttribute("otp"));
			String E_OTP = request.getParameter("otp");
			if (G_OTP.equalsIgnoreCase(E_OTP)) {
				request.setAttribute("OtpMatch", "OTP Match");
				request.getRequestDispatcher("newpassword.jsp").forward(request, response);
			} else {
				request.setAttribute("msg", "OTP not matched");
				request.getRequestDispatcher("SendOTP.jsp").forward(request, response);
			}
		}
        else if(action.equalsIgnoreCase("Confirm"))
        {
        	String pswd = request.getParameter("newpassword");
        	String cpw = request.getParameter("confirmpassword");

        	CdataModel f = new CdataModel();
        	HttpSession session = request.getSession(false);
        	f = (CdataModel) session.getAttribute("UserData");
        	f.setPassword(pswd);
        	f.setCustomerid(f.getCustomerid());
        	
        	ForgotDao dao = new ForgotDao();
        	
        	if(pswd.equals(cpw))
        	{
        		int r= dao.resetPassword(f);
            	if(r>0)
            	{
            		response.sendRedirect("index.jsp");
            		System.out.println("Password Recovery Success..");
            	}
            	else
            	{
            		response.sendRedirect("newpassword.jsp");
            		System.out.println("Error");
            	}
        	}
        	else
        	{
        		System.out.println("New Password Not Match..");
        	}
        	
        }
    }
}
