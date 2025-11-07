package agricultureshopsys;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class Pageorderdetails
 */
@WebServlet("/Pageorderdetails")
public class Pageorderdetails extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Pageorderdetails() {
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
			if(request.getParameter("btndone")!=null)
			{
				String ordid=request.getParameter("btndone");
				
			
				db.Executequery("Update tbluserorderdetails SET orderstatus='Done' Where tranid="+ordid);
				  response.sendRedirect("admin/pageorderdetails.jsp");
			}
			
			
		}
		catch (Exception e) {
			// TODO: handle exception
		}
		
	}

}
