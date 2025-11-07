package agricultureshopsys;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;


/**
 * Servlet implementation class Pageproduct
 */
@WebServlet("/Pageproduct")
@MultipartConfig(
		  fileSizeThreshold = 1024 * 1024 * 1, // 1 MB
		  maxFileSize = 1024 * 1024 * 10,      // 10 MB
		  maxRequestSize = 1024 * 1024 * 100   // 100 MB
		)
public class Pageproduct extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private static final String SAVE_DIR = "images";

       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Pageproduct() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		try
		{
			// response.setContentType("text/html;charset=UTF-8");
		            
			
			DBcodeclass db=new DBcodeclass();
			
	      String serid,sername,stype,sdetailsm,ssise,pricea,disca,nprice,btname="",comname;
	    
	      serid=request.getParameterValues("txttypeid")[0].toString();
	      
	      sername=request.getParameterValues("txtservicename")[0].toString();
	 
	      stype=request.getParameterValues("txttypename")[0].toString();
	      sdetailsm=request.getParameterValues("txtdetails")[0].toString();
	     comname=request.getParameterValues("txtcomname")[0].toString();
	      nprice=request.getParameterValues("txtnetprice")[0].toString();
	      //btname=request.getParameterValues("submit")[0].toString();
	      
	      String fileName="";
	      
	      try
	      {
	    	  
	    	  Part filePart = request.getPart("file");
		        
	    	    fileName = extractFileName(filePart);
	    	    for (Part part : request.getParts()) {
	    	    	// part.write(mypath  + File.separator + fileName);
	    	    	// part.write(mypath  + "\\" + fileName);
	    	    	part.write("C:\\eclipse-workspace\\Onlineagriculshoping\\src\\main\\webapp\\images\\"+ fileName);
	    	    }  
	      }
	      catch (Exception e) {
			// TODO: handle exception
		}
	        
	        
	    
	//        System.out.println(savePath);
	  //    btname=request.getParameterValues("submit")[0].toString();
	      btname=request.getParameterValues("mode")[0].toString();     
	    
	      if(btname.toString().equals("I"))
	      {
	    	  
	    	  //stype,sdetailsm,ssise,pricea,disca,nprice
	    	  db.Executequery("Insert into tblproduct values("+serid+",'"+sername+"','"+stype+"','"+sdetailsm+"',"+nprice+",'images/"+fileName+"','"+comname+"',0)");
	  		  
	      }
	      else  if(btname.toString().equals("U"))
	      {
	    	
	    	  db.Executequery("update tblproduct SET  productnm='"+sername+"',prtype='"+stype+"',discrip='"+sdetailsm+"',amt="+nprice+",prphoto='images/"+fileName+"',compname="+comname+" Where prid="+serid);
	  			 
	      }
	      
	      try
	      {
	    	  	btname=request.getParameterValues("submit")[0].toString();
	    	  
	    	  if(btname.toString().equals("delete")) {
	    		  db.Executequery("Delete  from tblproduct Where prid ="+serid);
	    	  }
	    	 
	      }
	    catch (Exception e) {
			// TODO: handle exception
		}
	    
	      
	      
		
		
		response.sendRedirect("admin/index.jsp");
	     // response.getWriter().print("The file uploaded sucessfully.");
  	    
		}
		catch (Exception e) {
			System.out.println(""+e.getMessage().toString());
			
			
			// TODO: handle exception
		}

		
	}
	
	  private String extractFileName(Part part) {
		  try
		  {
          String contentDisp = part.getHeader("content-disposition");
          String[] items = contentDisp.split(";");
          for (String s : items) {
              if (s.trim().startsWith("filename")) {
                  return s.substring(s.indexOf("=") + 2, s.length()-1);
              }
          }
		  }
		  catch (Exception e) {
			// TODO: handle exception
		}
		  
          return "";
      }

}
