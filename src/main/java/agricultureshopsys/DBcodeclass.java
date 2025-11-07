package agricultureshopsys;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;

public class DBcodeclass {
	static String url="jdbc:mysql://localhost:3306/";
	static String dbname="agreeiventdb";
	static String usname="root";
	static String  pass="";
	
	
	public static Connection conn=null;
	Statement stmt=null;
	
	public DBcodeclass()
	{
		try
		{
		

			Class.forName("com.mysql.jdbc.Driver");
			conn=DriverManager.getConnection(url+dbname,usname,pass);
			
		}
		catch (Exception e) {
			// TODO: handle exception
		}
		
	}
	
	public String imagepath()
	{
		return "C:\\workspace\\Onlineagriculshoping\\src\\main\\webapp\\images";
	}
	public void Executequery(String sql)
	{
		try
		{
			
			stmt=(Statement) conn.createStatement();
			stmt.execute(sql);
			
		}catch (Exception e) {
			// TODO: handle exception
		}
	}
	
	public ResultSet GetdataResult(String sql)
	{
		ResultSet cc=null;
		try
		{
			
			stmt=(Statement) conn.createStatement();
			cc=stmt.executeQuery(sql);
			
			//cc=stmt.
			
		}catch (Exception e) {
			// TODO: handle exception
		}
		
		return cc;
	}




}
