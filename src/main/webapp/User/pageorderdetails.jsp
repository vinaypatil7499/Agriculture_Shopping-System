<%@page import="agricultureshopsys.DBcodeclass"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

   <%@page import="java.sql.ResultSet" %>
    
                 <%   
                          String str1="1";
                    	
                 
                 DBcodeclass db1=new DBcodeclass();
                        
                          
                %>
<%@include file="header.jsp" %>
      <!-- Main Content -->
      <div class="main-content">
        <section class="section">
          <div class="section-body">
          <form  name="form1" method="post" action="" enctype="multipart/form-data">
            <div class="row">
             
              
              
                              <div class="col-12 col-md-12 col-lg-12">
                <div class="card">
                  <div class="card-header">
                    <h4>Order Details</h4>
                  </div>
                  <div class="card-body">
                    <table class="table">
                      <thead>
                        <tr>
                          <th scope="col">#</th>
                          <th scope="col">Date</th>
                          <th scope="col">User Name</th>
                         
                          <th scope="col">Details</th>
                         
                          <th scope="col">Net Price</th>
                          <th scope="col">Status</th>
                          
                         
                        </tr>
                      </thead>
                      <tbody>
                      
                          <%   
                          String str="";
                    		  
                          DBcodeclass db=new DBcodeclass();
                    		  ResultSet rs=db.GetdataResult("Select * from tbluserorderdetails Where userid="+sessiondd.getAttribute("userid"));
                    		  while(rs.next()) {
                    			  
                    			
                %>
               
                        <tr>
                       
                          <td style="cursor: pointer;"  onmousedown="setEditdata(<%= str%>)"><%= rs.getString("tranid")%></td>
                          <td style="cursor: pointer;" onmousedown="setEditdata(<%= str%>)"><%= rs.getString("trandate")%></td>
<td style="cursor: pointer;" onmousedown="setEditdata(<%= str%>)"><%= rs.getString("username")%></td>
<td style="cursor: pointer;" onmousedown="setEditdata(<%= str%>)"><%= rs.getString("descrip")%></td>
<td style="cursor: pointer;" onmousedown="setEditdata(<%= str%>)"><%= rs.getString("totamt")%></td>
<td style="cursor: pointer;" onmousedown="setEditdata(<%= str%>)"><%= rs.getString("orderstatus")%></td>
<td style="cursor: pointer;" onmousedown="setEditdata(<%= str%>)"><a href="pageorderdisplay.jsp?tranid=<%= rs.getString("tranid")%>" class="btn btn-primary">Details</a></td>
                      </tr>
                         <% } %>
                      </tbody>
                    </table>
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