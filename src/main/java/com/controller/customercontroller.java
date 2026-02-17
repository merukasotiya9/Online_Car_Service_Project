package com.controller;

import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.Dao.CustomerDao;
import com.model.BookModel;
import com.model.CdataModel;




@WebServlet("/customercontroller")
public class customercontroller extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    
    public customercontroller() 
    {
    	
    }

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response)  
			throws ServletException, IOException 
	{
		
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response)  
			throws ServletException, IOException
	{
		String action=request.getParameter("action");
		if(action.equalsIgnoreCase("register"))
		{
			CdataModel cmodel=new CdataModel();
			cmodel.setFirstname(request.getParameter("firstname"));
			cmodel.setLastname(request.getParameter("lastname"));
			cmodel.setEmail(request.getParameter("email"));
			cmodel.setMobileno(request.getParameter("mobileno"));
			cmodel.setAddress(request.getParameter("address"));
			cmodel.setCity(request.getParameter("city"));
			cmodel.setState(request.getParameter("state"));
			cmodel.setPincode(Integer.parseInt(request.getParameter("pincode")));
			cmodel.setGender(request.getParameter("gender"));
			cmodel.setPassword(request.getParameter("password"));
			
			int x= new CustomerDao().customerRegistration(cmodel);
			if(x>0)
			{
				request.setAttribute("msg", "User Registration Successfully...");
				request.getRequestDispatcher("login.jsp").forward(request, response);
			}
			else
			{
				request.setAttribute("msg", "User Registration Not Successfully..");
				request.getRequestDispatcher("registration.jsp").forward(request, response);
			}
		}
		else if(action.equalsIgnoreCase("login"))
		{
			CdataModel lmodel=new CdataModel();
			lmodel.setEmail(request.getParameter("email"));
			lmodel.setPassword(request.getParameter("password"));
			
			CdataModel model=new CustomerDao().customerLogin(lmodel);
			if(model != null)
			{
				HttpSession session=request.getSession(true);
				session.setAttribute("model", model);
				session.setAttribute("firstname", model.getFirstname());
				session.setAttribute("lastname", model.getLastname());
				request.getRequestDispatcher("cust-home.jsp").forward(request, response);
			}
			else
			{
				response.sendRedirect("login.jsp");
			}
		}
		
		else if(action.equalsIgnoreCase("Book"))
		{
			BookModel bmodel = new BookModel();
			bmodel.setCustomerid(Integer.parseInt(request.getParameter("customerid")));
			bmodel.setSubserviceid(Integer.parseInt(request.getParameter("subserviceid")));
			SimpleDateFormat sd = new SimpleDateFormat("dd/mm/yyyy");
			Date d1 = new Date();
			bmodel.setBookdate(sd.format(d1));
			bmodel.setBstatus("pending");
			bmodel.setPstatus("pending");
			bmodel.setPrice(request.getParameter("price"));
			
			int x = new CustomerDao().addBookData(bmodel);
			if(x>0)
			{
				response.sendRedirect("index.jsp");
			}
		}
	}

}
