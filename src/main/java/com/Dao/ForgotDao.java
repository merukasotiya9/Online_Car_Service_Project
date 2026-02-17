package com.Dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.model.CdataModel;
import com.util.DButil;

public class ForgotDao {

	public CdataModel checkEmail(String email) {
		CdataModel fp = new CdataModel();

		try {
			Connection cn = new DButil().getConnectionData();
			String sql = "select * from cdata where email=?";
			PreparedStatement pstmt = cn.prepareStatement(sql);
			pstmt.setString(1, email);

			ResultSet rs = pstmt.executeQuery();

			if (rs.next()) {
				fp.setCustomerid(rs.getInt(1));
				fp.setEmail(rs.getString("email"));
				fp.setFirstname(rs.getString(2));
				fp.setLastname(rs.getString(3));
			} else {
				fp = null;
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}

		return fp;
	}

	public int resetPassword(CdataModel f) {
		int r = 0;

		Connection cn = new DButil().getConnectionData();
		String sql = "update cdata set password=? where cid=?";
		try {
			PreparedStatement prst = cn.prepareStatement(sql);
			prst.setString(1, f.getPassword());
			prst.setInt(2, f.getCustomerid());
			r = prst.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
		}

		return r;
	}

}
