<%@page import="agricultureshopsys.DBcodeclass"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

   <%@page import="java.sql.ResultSet" %>
    
                 <%   
                          String str1="1";
                    		  
                         DBcodeclass db1=new DBcodeclass();
                          try
                          {
                    		  ResultSet rs1=db1.GetdataResult("Select MAX(prid) as prid from tblproduct");
                    		 if(rs1.next()) {
                    			  
                    			  str1=(Integer.parseInt(rs1.getString("prid"))+1) +"";
                    			  
                    		  }
                          }
                          catch(Exception ex){}
                          
                %>
<%@include file="header.jsp" %>
      <!-- Main Content -->
      <div class="main-content">
        <section class="section">
          <div class="section-body">
            <div class="row">
              <div class="col-12 col-md-6 col-lg-6">
            
       <script type="text/javascript">
                function setEditdata(serid,sertyname,typenm,detailss,netpr)
                {
                	document.form1.mode.value="U";
                	document.form1.txttypeid.value=serid;
                	document.form1.txtservicename.value=sertyname;
                	document.form1.txttypename.value=typenm;
                	document.form1.txtdetails.value=detailss;
                	
                	document.form1.txtnetprice.value=netpr;
                	
                }
              </script>
              
                <div class="card">
                <form  name="form1" method="post" action="../Pageproduct" enctype="multipart/form-data">
                  <div class="card-header">
                    <h4>Product</h4>
                  </div>
                  
                   <input type="hidden" name="mode" value="I"/>
                  <div class="card-body">
                    <div class="form-group row">
                      <label for="inputEmail3" class="col-sm-3 col-form-label">ID</label>
                      <div class="col-sm-9">
                        <input type="text" class="form-control" id="txttypeid" name="txttypeid" placeholder="Type ID" value=<%= str1%>>
                      </div>
                    </div>
                      <div class="form-group row">
                      <label for="inputPassword3" class="col-sm-3 col-form-label">productnm</label>
                      <div class="col-sm-9">
                        <input type="text" class="form-control" id="txtservicename" name="txtservicename" placeholder="Product Name">
                      </div>
                    </div>
                    <div class="form-group row">
                      <label for="inputPassword3" class="col-sm-3 col-form-label">Type Name</label>
                      <div class="col-sm-9">
                          <select name="txttypename" id="txttypename" class="form-control">
          <option value="">-- Select Type--</option>
          <% 
          ResultSet rs2=db1.GetdataResult("Select * from tblprodtype");
 		 while(rs2.next()) {
 			  
 			 %>
 			  <option value="<%= rs2.getString("typenm")%>"><%= rs2.getString("typenm")%></option>
 			 <%
 			
 			  
 		  }
 		 
          %>
                        </select>
                      </div>
                    </div>  
                      <div class="form-group row">
                      <label for="inputPassword3" class="col-sm-3 col-form-label">Company Name</label>
                      <div class="col-sm-9">
                        <input type="text" class="form-control" id="txtcomname" name="txtcomname" placeholder="Company">
                      </div>
                    </div>
                    
               <div class="form-group row">
                      <label for="inputPassword3" class="col-sm-3 col-form-label">Details</label>
                      <div class="col-sm-9">
                        <input type="text" class="form-control" id="txtdetails" name="txtdetails" placeholder="Details">
                      </div>
                    </div>
                    
                      <div class="form-group row">
                      <label for="inputPassword3" class="col-sm-3 col-form-label">Amt</label>
                      
                      <div class="col-sm-9">
                    
                    <input type="text" class="form-control" id="txtnetprice" name="txtnetprice" placeholder="Price">
                      </div>
                    </div>
                      <div class="form-group row">
                      <label for="inputPassword3" class="col-sm-3 col-form-label">Image</label>
                      <div class="col-sm-9">
                       <input type="file" class="form-control" name="file" />
                      </div>
                    </div>
                    
                
                  </div>
                  <div class="card-footer">
                  
                    <button type="submit" class="btn btn-primary"  value="save">Save</button>
                    <button type="submit" class="btn btn-primary"  value="update">Update</button>
                     <button type="submit" class="btn btn-primary"  name="submit" value="delete">Delete</button>
                     
                  </div>
                  </form>
                </div>
                

        
              </div>
              
              
                              <div class="col-12 col-md-6 col-lg-6">
                <div class="card">
                  <div class="card-header">
                    <h4>Product List</h4>
                  </div>
                  <div class="card-body">
                    <table class="table">
                      <thead>
                        <tr>
                          <th scope="col">#</th>
                          <th scope="col">ID</th>
                          <th scope="col">Product</th>
                          <th scope="col">Type</th>
                          <th scope="col">Details</th>
                         
                          <th scope="col">Price</th>
                          <th scope="col">Image</th>
                          
                         
                        </tr>
                      </thead>
                      <tbody>
                      
                          <%   
                          String str="";
                    		  
                    		  DBcodeclass db=new DBcodeclass();
                    		  ResultSet rs=db.GetdataResult("Select * from tblproduct");
                    		  while(rs.next()) {
                    			  
                    			 str="'"+rs.getString("prid")+"','"+rs.getString("productnm")+"','"+rs.getString("prtype")+"','"+rs.getString("discrip")+"','"+rs.getString("amt")+"'";
                    			  
                       
                %>
               
                        <tr>
                        <td scope="row"></td>
                          <td style="cursor: pointer;"  onmousedown="setEditdata(<%= str%>)"><%= rs.getString("prid")%></td>
                          <td style="cursor: pointer;" onmousedown="setEditdata(<%= str%>)"><%= rs.getString("productnm")%></td>
<td style="cursor: pointer;" onmousedown="setEditdata(<%= str%>)"><%= rs.getString("prtype")%></td>
<td style="cursor: pointer;" onmousedown="setEditdata(<%= str%>)"><%= rs.getString("discrip")%></td>
<td style="cursor: pointer;" onmousedown="setEditdata(<%= str%>)"><%= rs.getString("amt")%></td>

<td style="cursor: pointer;" onmousedown="setEditdata(<%= str%>)"><img src="../<%= rs.getString("prphoto")%>" width="100" height="100"/></td>                          
                        </tr>
                         <% } %>
                      </tbody>
                    </table>
                  </div>
                </div>
        </div>
             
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
  <script src="assets/js/app.min.js"></script>
  <!-- JS Libraies -->
  <!-- Page Specific JS File -->
  <!-- Template JS File -->
  <script src="assets/js/scripts.js"></script>
  <!-- Custom JS File -->
  <script src="assets/js/custom.js"></script>
</body>


<!-- basic-form.html  21 Nov 2019 03:54:41 GMT -->
</html>