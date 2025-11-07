package agricultureshopsys;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/*
import java.io.*;
import java.util.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.mail.*;
import javax.mail.internet.*;
import javax.activation.*;
*/
/**
 * Servlet implementation class Register
 */
@WebServlet("/Register")
public class Register extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Register() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.setContentType("text/html");
		PrintWriter aa=null;
		try
		{
			
			DBcodeclass db=new DBcodeclass();
			
	      String usname,contact,addr,email,pass,adharno,msg="";
	      usname=request.getParameter("txtusernm");
	      
	      contact=request.getParameter("txtcontact");
	      addr=request.getParameter("txtaddr");
	      email=request.getParameter("txtemail");
	      pass=request.getParameter("txtpasss");
	      msg="Welcome! Email:"+email+" pass:"+pass;
	      
		db.Executequery("Insert into tbluserinfo(usernm,emailid,password,contact,address) values('"+usname+"','"+email+"','"+pass+"','"+contact+"','"+addr+"')");
		//System.out.println("Excute sucessfully..");
		//aa.println("Registration sucessfully..");
		//System.out.println("https://www.fast2sms.com/dev/bulkV2?authorization=5bEMkBOXl9LtpFZRU0ig6CvVy4nWHwTGz37qdDmSh21A8xoacjmpaxQfkyGPrDg4jZXAiKczFBIvL2HE&route=v3&sender_id=FTWSMS&message=hello&language=english&flash=0&numbers=9922209245");
		//response.sendRedirect("https://www.fast2sms.com/dev/bulkV2?authorization=5bEMkBOXl9LtpFZRU0ig6CvVy4nWHwTGz37qdDmSh21A8xoacjmpaxQfkyGPrDg4jZXAiKczFBIvL2HE&route=v3&sender_id=FTWSMS&message=hello&language=english&flash=0&numbers=9922209245");
		response.sendRedirect("https://www.fast2sms.com/dev/bulkV2?authorization=5bEMkBOXl9LtpFZRU0ig6CvVy4nWHwTGz37qdDmSh21A8xoacjmpaxQfkyGPrDg4jZXAiKczFBIvL2HE&route=v3&sender_id=FTWSMS&message="+msg+"&language=english&flash=0&numbers="+contact);
		
		response.sendRedirect("index.html");
		
		
		/*
		 String to = "indrajitgharge17@gmail.com";
		 
	      // Sender's email ID needs to be mentioned
	      String from = "indrajitgharge17@gmail.com";
	 
	      // Assuming you are sending email from localhost
	      String host = "localhost";
	 
	      // Get system properties
	      Properties properties = System.getProperties();
	 
	      // Setup mail server
	      properties.setProperty("mail.smtp.host", host);
	 
	      // Get the default Session object.
	      Session session = Session.getDefaultInstance(properties);
	      
	      // Set response content type
	      response.setContentType("text/html");
	      PrintWriter out = response.getWriter();

	      try {
	         // Create a default MimeMessage object.
	         MimeMessage message = new MimeMessage(session);
	         
	         // Set From: header field of the header.
	         message.setFrom(new InternetAddress(from));
	         
	         // Set To: header field of the header.
	         message.addRecipient(Message.RecipientType.TO, new InternetAddress(to));
	         
	         // Set Subject: header field
	         message.setSubject("This is the Subject Line!");
	         
	         // Now set the actual message
	         message.setText("This is actual message");
	         
	         // Send message
	         Transport.send(message);
	         String title = "Send Email";
	         String res = "Sent message successfully....";
	         String docType =
	            "<!doctype html public \"-//w3c//dtd html 4.0 " + "transitional//en\">\n";
	         
	         out.println(docType +
	            "<html>\n" +
	               "<head><title>" + title + "</title></head>\n" +
	               "<body bgcolor = \"#f0f0f0\">\n" +
	                  "<h1 align = \"center\">" + title + "</h1>\n" +
	                  "<p align = \"center\">" + res + "</p>\n" +
	               "</body> </html>"
	         );
	      } catch (Exception ex) {
	        // mex.printStackTrace();
	      }
	 
	*/      
		}
		catch (Exception e) {
			System.out.println(""+e.getMessage().toString());
			
			
			// TODO: handle exception
		}

	}

}
