<%@page import="agricultureshopsys.DBcodeclass"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

   <%@page import="java.sql.ResultSet" %>
    
                 <%   
                          String str1="1";
                    		  
                         DBcodeclass db1=new DBcodeclass();
                          try
                          {
                    		  ResultSet rs1=db1.GetdataResult("Select MAX(typeid) as typeid from tblprodtype");
                    		 if(rs1.next()) {
                    			  
                    			  str1=(Integer.parseInt(rs1.getString("typeid"))+1) +"";
                    			  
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
                function setEditdata(serid,sertyname)
                {
                	document.form1.txttypeid.value=serid;
                	document.form1.txttypename.value=sertyname;
                	
                }
              </script>
              
                <div class="card">
                <form  name="form1" method="get" action="../Producttype">
                  <div class="card-header">
                    <h4>Type</h4>
                  </div>
                  <div class="card-body">
                    <div class="form-group row">
                      <label for="inputEmail3" class="col-sm-3 col-form-label">Type ID</label>
                      <div class="col-sm-9">
                        <input type="text" class="form-control" id="txttypeid" name="txttypeid" placeholder="Type ID" value=<%= str1%>>
                      </div>
                    </div>
                    <div class="form-group row">
                      <label for="inputPassword3" class="col-sm-3 col-form-label">Type Name</label>
                      <div class="col-sm-9">
                        <input type="text" class="form-control" id="txttypename" name="txttypename" placeholder="Product Type">
                      </div>
                    </div>
             
                
                  </div>
                  <div class="card-footer">
                  
                    <button type="submit" class="btn btn-primary" name="submit" value="save">Save</button>
                    <button type="submit" class="btn btn-primary" name="submit" value="update">Update</button>
                     <button type="submit" class="btn btn-primary" name="submit" value="delete">Delete</button>
                     
                  </div>
                  </form>
                </div>
                

        
              </div>
              
              
                              <div class="col-12 col-md-6 col-lg-6">
                <div class="card">
                  <div class="card-header">
                    <h4> Type List</h4>
                  </div>
                  <div class="card-body">
                    <table class="table">
                      <thead>
                        <tr>
                          <th scope="col">#</th>
                          <th scope="col">ID</th>
                          <th scope="col">Type</th>
                         
                        </tr>
                      </thead>
                      <tbody>
                      
                          <%   
                          String str="";
                    		  
                    		  DBcodeclass db=new DBcodeclass();
                    		  ResultSet rs=db.GetdataResult("Select * from tblprodtype");
                    		  while(rs.next()) {
                    			  
                    			  str="'"+rs.getString("typeid")+"','"+rs.getString("typenm")+"'";
                    			  
                       
                %>
               
                        <tr>
                        <td scope="row"></td>
                          <td style="cursor: pointer;"  onmousedown="setEditdata(<%= str%>)"><%= rs.getString("typeid")%></td>
                          <td style="cursor: pointer;" onmousedown="setEditdata(<%= str%>)"><%= rs.getString("typenm")%></td>
                          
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