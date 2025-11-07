package agricultureshopsys;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;



/**
 * Servlet implementation class Login
 */
@WebServlet("/Login")
public class Login extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Login() {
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
			
	      String email,pass;
	    
	      email=request.getParameter("txtemail");
	      pass=request.getParameter("txtpasss");
	      
	      if(email.toString().equals("admin@gmail.com") && pass.toString().equals("1234"))
	      {

	  		//System.out.println("https://www.fast2sms.com/dev/bulkV2?authorization=5bEMkBOXl9LtpFZRU0ig6CvVy4nWHwTGz37qdDmSh21A8xoacjmpaxQfkyGPrDg4jZXAiKczFBIvL2HE&route=v3&sender_id=FTWSMS&message=hello&language=english&flash=0&numbers=9922209245");
	  		
	  		response.sendRedirect("admin/index.jsp");  
	    	  
	      }
	      else
	      {
	    	  
	    	  
	    ResultSet rs=db.GetdataResult("Select * from tbluserinfo Where emailid='"+email+"' AND password='"+pass+"'");
	    if(rs.next())
	    {
	    	 HttpSession session=request.getSession();  
	         session.setAttribute("userid",rs.getString("userid"));  
	         session.setAttribute("username",rs.getString("usernm"));  
	    	//response.getWriter().append("Suucess..").append(request.getContextPath());
	         response.sendRedirect("User/index.jsp");
	    	//aa.println("Valid User Login");
	    }
	    else
	    {
	    	response.getWriter().append("Fail").append(request.getContextPath());
			
	    	aa.println("Invalid Login");
				
	    }
	    
	    
	      }
	      
		
		}
		catch (Exception e) {
			System.out.println(""+e.getMessage().toString());
			
			
			// TODO: handle exception
		}

	}

}
