package com.controller;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

import java.io.File;
import java.io.IOException;

import com.Dao.AdminDao;
import com.model.servicemodel;
import com.model.subservicemodel;


@WebServlet("/Admincontroller")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 512, // 512MB
maxFileSize = 1024 * 1024 * 512, // 512MB
maxRequestSize = 1024 * 1024 * 512) // 512MB
public class Admincontroller extends HttpServlet {
	private static final long serialVersionUID = 1L;
   
    public Admincontroller() 
    {
        super();
   
    }
    private String extractfilename(Part file) { String cd =
    		  file.getHeader("content-disposition");
    		  System.out.println("Image File is... "+cd); String[] items = cd.split(";");
    		  for (String string : items) 
    		  { 
    			  if (string.trim().startsWith("filename")) 
    		  {
    				  return string.substring(string.indexOf("=") + 2, string.length()-1); 
    		  } 
    			  }
    		  			return ""; 
    		  }
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException 
	{
		String action=request.getParameter("action");
		if(action.equalsIgnoreCase("login"))
		{
			String username=request.getParameter("username");
			String password=request.getParameter("password");
			
			if(username.equals("meru") && password.equals("meru123"))
			{
				response.sendRedirect("admiin/dashboard.jsp");
			}
			else
			{
				response.sendRedirect("admiin/index.jsp");
			}
		}
		else if(action.equalsIgnoreCase("addservices"))
		{
			String savePath = "C:\\Users\\Admin\\Desktop\\New folder\\Car_Service_Project\\src\\main\\webapp\\serviceimage";
			File fileSaveDir=new File(savePath);
			if (!fileSaveDir.exists()) {
				fileSaveDir.mkdir();
			}
			Part file=request.getPart("image");
		 	String fileName=file.getSubmittedFileName();
		    file.write(savePath+File.separator+fileName);

			servicemodel sm=new servicemodel();
			sm.setServicename(request.getParameter("servicename"));
			sm.setImage(fileName);
			
			int x=new AdminDao().addServices(sm);
			if(x>0)
			{
				response.sendRedirect("admiin/dashboard.jsp");
			}
			else
			{
				response.sendRedirect("admiin/addservice.jsp");
			}
		}
		else if(action.equalsIgnoreCase("addsubservices"))
		{
			String savePath = "C:\\Users\\Admin\\Desktop\\New folder\\Car_Service_Project\\src\\main\\webapp\\serviceimage";
			File fileSaveDir=new File(savePath);
			if (!fileSaveDir.exists()) {
				fileSaveDir.mkdir();
			}
			Part file=request.getPart("image");
		 	String fileName=file.getSubmittedFileName();
		    file.write(savePath+File.separator+fileName);

			subservicemodel ssm=new subservicemodel();
			ssm.setServiceid(Integer.parseInt(request.getParameter("serviceid")));
			ssm.setSubservicename(request.getParameter("subservicename"));
			ssm.setFeatures(request.getParameter("features"));
			ssm.setPrice(request.getParameter("price"));
			ssm.setImage(fileName);
			
			int x=new AdminDao().addSubServices(ssm);
			if(x>0)
			{
				response.sendRedirect("admiin/dashboard.jsp");
			}
			else
			{
				response.sendRedirect("admiin/addsubservice.jsp");
			}
		}
	}

}
