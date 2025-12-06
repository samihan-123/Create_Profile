package com.pack1;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/reg")
public class UserRegistrationServlet extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		UserBean bean = new UserBean();

		bean.setU_name(req.getParameter("uname"));
		bean.setU_pwd(req.getParameter("upwd"));
		bean.setU_fname(req.getParameter("ufname"));
		bean.setU_lname(req.getParameter("ulname"));
		bean.setU_mail(req.getParameter("umail"));
		bean.setU_phone(req.getParameter("uphone"));

		UserRegistrationDAO dao_obj = new UserRegistrationDAO();
		int rowCount = dao_obj.insert_NewUserRecord(bean);
		if (rowCount == 0) {
			req.setAttribute("msg", "Data NOT Inserted");
			req.getRequestDispatcher("Register.jsp").forward(req, res);
		} else {
			req.setAttribute("msg", "Record inserted in the database");
			req.getRequestDispatcher("Register.jsp").forward(req, res);
		}
	}
}