package agricultureshopsys;

import java.io.IOException;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;



/**
 * Servlet implementation class Pageorder
 */
@WebServlet("/Pageorder")
public class Pageorder extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Pageorder() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		//response.getWriter().append("Served at: ").append(request.getContextPath());
		
		try
		{
			DBcodeclass db=new DBcodeclass();
			if(request.getParameter("btnadd")!=null)
			{
				   String servid="",servnm="",discrip="",price="",qty="",totpr="";
				     
				   servid=request.getParameter("txttypename");
				  // servnm=request.getParameter("txtproduct");
				   discrip=request.getParameter("txtdetails");
				   price=request.getParameter("txtprice");
				   qty=request.getParameter("txtqty");
				   totpr=request.getParameter("txttemptotamt");
				   
 
				  ResultSet rs3=db.GetdataResult("Select * from tblproduct Where prid="+servid);
			 		 while(rs3.next()) {
			 			servnm=rs3.getString("productnm");
			 			
			 		 }
				   
			 		//servid,'servnm','discrip',price,qty,totpr
				 
				    	  db.Executequery("Insert into tbltemporder(prid,prname,descrip,price,qty,totprice) values("+servid+",'"+servnm+"','"+discrip+"',"+price+","+qty+","+totpr+")");
				  			  
				    	  response.sendRedirect("User/pageorder.jsp");
			}
			else if(request.getParameter("btndeletech")!=null)
			{
				 String prodid=request.getParameter("btndeletech");
				 
				 db.Executequery("Delete from  tbltemporder Where tranid="+prodid+"");
	  			  
				 response.sendRedirect("User/pageorder.jsp");
			}
			else if(request.getParameter("btnsubmit")!=null)
			{
				String tranid="",trandate="",descrip="",userid="",username="",totamt="";
				
				userid=request.getParameter("txtuserid");
				username=request.getParameter("txtusernm");
				tranid=request.getParameter("txtorderid");
				trandate=request.getParameter("txttrandate");
				descrip=request.getParameter("txtdiscrip");
				
				totamt=request.getParameter("txtnetamt");
				
				 
				 
			 		 
			 	
			 		 
			 		  db.Executequery("Insert into tbluserorderdetails values("+tranid+",'"+trandate+"',"+userid+",'"+username+"','"+descrip+"',"+totamt+",'Pending')");
			 			
			 		 ResultSet rs3=db.GetdataResult("Select * from tbltemporder");
				 		 while(rs3.next()) {
				 			 
				 			 
				 			 																		//prid,prname,batch,purrate,salerate,mrp,qty,amt
				 			 db.Executequery("Insert into tbluserorderproduct values("+tranid+","+rs3.getString("prid")+",'"+rs3.getString("prname")+"','"+rs3.getString("descrip")+"',"+rs3.getString("price")+","+rs3.getString("qty")+","+rs3.getString("totprice")+")");
				 			db.Executequery("Update tblproduct SET availqty=availqty-"+rs3.getString("qty")+" Where prid="+rs3.getString("prid"));
				 			 
				 		
				 		 }
				 		 
				 		 
			 		  
				 db.Executequery("Delete from tbltemporder");
				 
				 response.sendRedirect("User/pageorder.jsp");
			}
			
				
		}
		catch (Exception e) {
			// TODO: handle exception
		}

		
	}

}
