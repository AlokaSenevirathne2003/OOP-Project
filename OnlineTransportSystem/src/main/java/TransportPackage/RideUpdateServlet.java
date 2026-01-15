package TransportPackage;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/UpdateServlet")
public class RideUpdateServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String id = request.getParameter("id");
		String name = request.getParameter("name");
		String email = request.getParameter("email");
		String contact = request.getParameter("number");
		String pickup_location = request.getParameter("pickup_location");
		String drop_location = request.getParameter("drop_location");

		boolean isTrue;
		isTrue = RideController.updateData(id,name, contact, email, pickup_location, drop_location);
	
		if(isTrue == true) {
			List<RideModel> rideDetails = RideController.getById(id);
			request.setAttribute("rideDetails", rideDetails);
			String alertMessage = "Data updateed successfully!";
			response.getWriter().println("<script>alert('"+alertMessage+"'); window.location.href='GetAllServlet'</script>");
		}
		else {
			RequestDispatcher dis2 = request.getRequestDispatcher("wrong.jsp");
			dis2.forward(request, response);
		}
	}

}
