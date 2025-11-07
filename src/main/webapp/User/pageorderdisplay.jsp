<%@page import="agricultureshopsys.DBcodeclass"%>
<%@page import="java.net.http.HttpRequest"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

   <%@page import="javax.servlet.http.HttpServletRequest" %>
   <%@page import="java.sql.ResultSet" %>
    
                 <%   
                          String str1="1";
                 String totamt="0";
                 
                 DBcodeclass db1=new DBcodeclass();
                      
                 String orderid="",trandate="",userid="",usernm="",descrip="";
                 
                          
                          
                          try
                          {
                        	  
                             		  ResultSet rs1=db1.GetdataResult("Select * from tbluserorderdetails where tranid="+request.getParameter("tranid"));
                             		 if(rs1.next()) {
                             			orderid=rs1.getString("tranid")+"";
                             			trandate=rs1.getString("trandate")+"";
                             			userid=rs1.getString("userid")+"";
                             			usernm=rs1.getString("username")+"";
                             			descrip=rs1.getString("descrip")+"";
                             			totamt=rs1.getString("totamt")+"";
                             			 
                             			  
                             		  }
                          }
                          catch(Exception ex){}
                          
                          
                %>
<%@include file="header.jsp" %>
      <!-- Main Content -->
      <div class="main-content">
        <section class="section">
          <div class="section-body">
           <form  name="form1" method="get" action="" enctype="multipart/form-data">
            <div class="row">
              <div class="col-12 col-md-12 col-lg-12">
            

              
                <div class="card">
               
                  <div class="card-header">
                      <h4>User Order</h4></br>
                     <h4>Online Agriculture Inventoy System</h4>
                    
                  </div>
                  
                   <input type="hidden" name="mode" value="I"/>
                  <div class="card-body">
                    <div class="form-group row">
                      <label for="inputEmail3" class="col-sm-3 col-form-label">Order ID</label>
                      <div class="col-sm-3">
                        <%=orderid %>
                      </div>
                       <label for="inputEmail3" class="col-sm-3 col-form-label">Date</label>
                      <div class="col-sm-3">
                        <%=trandate %>
                      </div>
                    </div>
                      <div class="form-group row">
                      <label for="inputPassword3" class="col-sm-3 col-form-label">User  ID</label>
                      <div class="col-sm-3">
                        <%=userid %>
                      </div>
                       <label for="inputPassword3" class="col-sm-3 col-form-label">User Name</label>
                      <div class="col-sm-3">
                       <%=usernm %>
                      </div>
                    </div>
                  
          
                      <div class="form-group row">
                      <label for="inputPassword3" class="col-sm-3 col-form-label">Description</label>
                      <div class="col-sm-9">
                       <%=descrip %>
                      </div>
                    </div>
                      <div class="form-group row">
                      <label for="inputPassword3" class="col-sm-3 col-form-label">Net Amt</label>
                      <div class="col-sm-9">
                       <%=totamt %>
                      </div>
                    </div>
                    
                    <div class="form-group row">
                    <table class="table">
                      <thead>
                        <tr>
                          
                          <th scope="col">Product</th>
                          <th scope="col">Details</th>
                          <th scope="col">Price</th>
                          <th scope="col">Qty</th>
                          <th scope="col">Net Price</th> 
                         
                        </tr>
                      </thead>
                      <tbody>

                      
                          <%   
                          String str="";
                    		  
                    		  DBcodeclass db=new DBcodeclass();
                    		  ResultSet rs=db.GetdataResult("Select * from tbluserorderproduct Where tranid="+request.getParameter("tranid"));
                    		// rs=db.GetdataResult("Select * from tblseedorder");
                    		  while(rs.next()) {
                    			  
                    			
                       
                %>
               
                        <tr>
                       
                          <td style="cursor: pointer;" onmousedown="setEditdata(<%= str%>)"><%= rs.getString("prname")%></td>
<td style="cursor: pointer;" onmousedown="setEditdata(<%= str%>)"><%= rs.getString("details")%></td>
<td style="cursor: pointer;" onmousedown="setEditdata(<%= str%>)"><%= rs.getString("price")%></td>
<td style="cursor: pointer;" onmousedown="setEditdata(<%= str%>)"><%= rs.getString("qty")%></td>
<td style="cursor: pointer;" onmousedown="setEditdata(<%= str%>)"><%= rs.getString("amt")%></td>
                 </tr>
                         <% } %>
                      </tbody>
                    </table>
                    
                      </div>
                      
                      
                      
                    </div>
                    
                
                  </div>
               
                 
                </div>
                

        
              </div>
              
              
           
             
            
         </form>
            </div>
          </div>
        </section>
        <div class="settingSidebar">
          <a href="javascript:void(0)" class="settingPanelToggle"> <i class="fa fa-spin fa-cog"></i>
          </a>
          <div class="settingSidebar-body ps-container ps-theme-default">
            <div class=" fade show active">
              <div class="setting-panel-header">Setting Panel
              </div>
              <div class="p-15 border-bottom">
                <h6 class="font-medium m-b-10">Select Layout</h6>
                <div class="selectgroup layout-color w-50">
                  <label class="selectgroup-item">
                    <input type="radio" name="value" value="1" class="selectgroup-input-radio select-layout" checked>
                    <span class="selectgroup-button">Light</span>
                  </label>
                  <label class="selectgroup-item">
                    <input type="radio" name="value" value="2" class="selectgroup-input-radio select-layout">
                    <span class="selectgroup-button">Dark</span>
                  </label>
                </div>
              </div>
              <div class="p-15 border-bottom">
                <h6 class="font-medium m-b-10">Sidebar Color</h6>
                <div class="selectgroup selectgroup-pills sidebar-color">
                  <label class="selectgroup-item">
                    <input type="radio" name="icon-input" value="1" class="selectgroup-input select-sidebar">
                    <span class="selectgroup-button selectgroup-button-icon" data-toggle="tooltip"
                      data-original-title="Light Sidebar"><i class="fas fa-sun"></i></span>
                  </label>
                  <label class="selectgroup-item">
                    <input type="radio" name="icon-input" value="2" class="selectgroup-input select-sidebar" checked>
                    <span class="selectgroup-button selectgroup-button-icon" data-toggle="tooltip"
                      data-original-title="Dark Sidebar"><i class="fas fa-moon"></i></span>
                  </label>
                </div>
              </div>
              <div class="p-15 border-bottom">
                <h6 class="font-medium m-b-10">Color Theme</h6>
                <div class="theme-setting-options">
                  <ul class="choose-theme list-unstyled mb-0">
                    <li title="white" class="active">
                      <div class="white"></div>
                    </li>
                    <li title="cyan">
                      <div class="cyan"></div>
                    </li>
                    <li title="black">
                      <div class="black"></div>
                    </li>
                    <li title="purple">
                      <div class="purple"></div>
                    </li>
                    <li title="orange">
                      <div class="orange"></div>
                    </li>
                    <li title="green">
                      <div class="green"></div>
                    </li>
                    <li title="red">
                      <div class="red"></div>
                    </li>
                  </ul>
                </div>
              </div>
              <div class="p-15 border-bottom">
                <div class="theme-setting-options">
                  <label class="m-b-0">
                    <input type="checkbox" name="custom-switch-checkbox" class="custom-switch-input"
                      id="mini_sidebar_setting">
                    <span class="custom-switch-indicator"></span>
                    <span class="control-label p-l-10">Mini Sidebar</span>
                  </label>
                </div>
              </div>
              <div class="p-15 border-bottom">
                <div class="theme-setting-options">
                  <label class="m-b-0">
                    <input type="checkbox" name="custom-switch-checkbox" class="custom-switch-input"
                      id="sticky_header_setting">
                    <span class="custom-switch-indicator"></span>
                    <span class="control-label p-l-10">Sticky Header</span>
                  </label>
                </div>
              </div>
              <div class="mt-4 mb-4 p-3 align-center rt-sidebar-last-ele">
                <a href="#" class="btn btn-icon icon-left btn-primary btn-restore-theme">
                  <i class="fas fa-undo"></i> Restore Default
                </a>
              </div>
            </div>
          </div>
        </div>
      </div>
      <footer class="main-footer">
        <div class="footer-left">
          <a href="templateshub.net">Student</a></a>
        </div>
        <div class="footer-right">
        </div>
      </footer>
    </div>
  </div>
  <!-- General JS Scripts -->
  <script src="../admin/assets/js/app.min.js"></script>
  <!-- JS Libraies -->
  <!-- Page Specific JS File -->
  <!-- Template JS File -->
  <script src="../admin/assets/js/scripts.js"></script>
  <!-- Custom JS File -->
  <script src="../admin/assets/js/custom.js"></script>
</body>


<!-- basic-form.html  21 Nov 2019 03:54:41 GMT -->
</html>