package com.Dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import com.model.servicemodel;
import com.model.subservicemodel;
import com.util.DButil;

public class AdminDao 
{
	Connection cn=null;
	
	public int addServices(servicemodel sm)
	{
		int x=0;
		cn=new DButil().getConnectionData();
		String qry="insert into service (servicename , image) values(? , ?)";
		
		try
		{
			PreparedStatement ps=cn.prepareStatement(qry);
			ps.setString(1, sm.getServicename());
			ps.setString(2, sm.getImage());
			x=ps.executeUpdate();
			cn.close();
		} 
		catch (Exception e) 
		{
			e.printStackTrace();
		}
		
		
		return x;
	}
	public int addSubServices(subservicemodel ssm)
	{
		int x=0;
		cn=new DButil().getConnectionData();
		String qry="insert into subservice (serviceid , subservicename ,features , price, image) values(? , ? , ? , ?, ?)";
		
		try
		{
			PreparedStatement ps=cn.prepareStatement(qry);
			ps.setInt(1, ssm.getServiceid());
			ps.setString(2, ssm.getSubservicename());
			ps.setString(3, ssm.getFeatures());
			ps.setString(4,ssm.getPrice());
			ps.setString(5, ssm.getImage());
			x=ps.executeUpdate();
			cn.close();
		} 
		catch (Exception e) 
		{
			e.printStackTrace();
		}
		return x;
	}
}
