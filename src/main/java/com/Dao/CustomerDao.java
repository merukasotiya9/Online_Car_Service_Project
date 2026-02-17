package com.Dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.model.BookModel;
import com.model.CdataModel;
import com.util.DButil;

public class CustomerDao {
	Connection cn = null;

	public int customerRegistration(CdataModel cmodel) {
		int x = 0;
		cn = DButil.getConnectionData();
		String query = "insert into cdata (firstname , lastname , email , mobileno , address , city , state , pincode , gender , password) values (?,?,?,?,?,?,?,?,?,?)";
		try {
			PreparedStatement ps = cn.prepareStatement(query);
			ps.setString(1, cmodel.getFirstname());
			ps.setString(2, cmodel.getLastname());
			ps.setString(3, cmodel.getEmail());
			ps.setString(4, cmodel.getMobileno());
			ps.setString(5, cmodel.getAddress());
			ps.setString(6, cmodel.getCity());
			ps.setString(7, cmodel.getState());
			ps.setInt(8, cmodel.getPincode());
			ps.setString(9, cmodel.getGender());
			ps.setString(10, cmodel.getPassword());
			x = ps.executeUpdate();
			cn.close();
		} catch (SQLException e) {
			e.printStackTrace();
		}

		return x;
	}

	public CdataModel customerLogin(CdataModel lmodel) {
		CdataModel model = null;

		cn = DButil.getConnectionData();
		String query = "select * from cdata where  email=? and password=?";
		try {
			PreparedStatement ps = cn.prepareStatement(query);
			ps.setString(1, lmodel.getEmail());
			ps.setString(2, lmodel.getPassword());
			ResultSet rs = ps.executeQuery();
			if (rs.next()) {
				model = new CdataModel();
				model.setCustomerid(rs.getInt(1));
				model.setFirstname(rs.getString(2));
				model.setLastname(rs.getString(3));
				model.setEmail(rs.getString(4));
				model.setMobileno(rs.getString(5));
				model.setAddress(rs.getString(6));
				model.setCity(rs.getString(7));
				model.setState(rs.getString(8));
				model.setPincode(rs.getInt(9));
				model.setGender(rs.getString(10));
				model.setPassword(rs.getString(11));
			}
			cn.close();
		} catch (SQLException e) {
			e.printStackTrace();
		}

		return model;
	}

	public String getSubServiceName(int subserviceid) {
		String name = null;
		Connection cn = new DButil().getConnectionData();
		String qry = "select * from subservice where subserviceid=? ";

		try {
			PreparedStatement pstmt = cn.prepareStatement(qry);
			pstmt.setInt(1, subserviceid);
			ResultSet rs = pstmt.executeQuery();
			if (rs.next()) {
				name = rs.getString(3);
			}
			cn.close();
		} catch (Exception e) {
			e.printStackTrace();
		}

		return name;
	}

	public int addBookData(BookModel bmodel) {
		int x = 0;
		Connection cn = new DButil().getConnectionData();
		String qry = "insert into book (subserviceid , customerid  , bstatus , pstatus , price , bookdate) values (?,?,?,?,?,?)";
		try {
			PreparedStatement pstmt = cn.prepareStatement(qry);
			pstmt.setInt(1, bmodel.getSubserviceid());
			pstmt.setInt(2, bmodel.getSubserviceid());
			pstmt.setString(3, bmodel.getBstatus());
			pstmt.setString(4, bmodel.getPstatus());
			pstmt.setString(5, bmodel.getPrice());
			pstmt.setString(6, bmodel.getBookdate());
			x = pstmt.executeUpdate();
			cn.close();
		} catch (Exception e) {
			e.printStackTrace();
		}

		return x;
	}
}
