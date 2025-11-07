package agricultureshopsys;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


/**
 * Servlet implementation class Producttype
 */
@WebServlet("/Producttype")
public class Producttype extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Producttype() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
		response.setContentType("text/html");
		PrintWriter aa=null;
		try
		{
			
			DBcodeclass db=new DBcodeclass();
			
	      String serid,sername,btname;
	      serid=request.getParameter("txttypeid");
	      
	      sername=request.getParameter("txttypename");
	 
	      btname=request.getParameter("submit");
	    //  File i=request.getFile("image");
	 	 
	      if(btname.toString().equals("save"))
	      {
	    	  db.Executequery("Insert into tblprodtype values("+serid+",'"+sername+"')");
	  			  
	      }
	      else  if(btname.toString().equals("update"))
	      {
	    	  db.Executequery("update tblprodtype SET  typenm='"+sername+"' Where typeid="+serid);
	  			 
	      }
	      else  if(btname.toString().equals("delete"))
	      {
	    	  db.Executequery("Delete  from tblprodtype Where typeid="+serid);
	      }
	      else
	      {}
	      
	      
		
		
		response.sendRedirect("admin/index.jsp");
		
		}
		catch (Exception e) {
			System.out.println(""+e.getMessage().toString());
			
			
			// TODO: handle exception
		}

	}

}
