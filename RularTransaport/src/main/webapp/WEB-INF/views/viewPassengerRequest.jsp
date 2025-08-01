<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.harshada.model.Passenger"%>
<%@ page import="com.harshada.model.Driver"%>
<%@ page import="com.harshada.model.Booking"%>

<html>
<head>
<title>All Passenger</title>
<style>
body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background-color: #f0f4fa;
    margin: 0;
    padding: 30px;
}

.dashboard-container {
    max-width: 95%;
    margin: auto;
    background-color: #ffffff;
    border-radius: 12px;
    box-shadow: 0 6px 18px rgba(0, 0, 50, 0.1);
    padding: 30px;
}

h2 {
    text-align: center;
    color: #1a3d6d;
    margin-bottom: 30px;
    font-size: 26px;
    text-transform: uppercase;
    letter-spacing: 1px;
}

table {
    width: 100%;
    border-collapse: separate;
    border-spacing: 0 12px;
}

th {
    background-color: #d6e6f5;
    color: #0c305c;
    padding: 12px;
    border-bottom: 2px solid #90caf9;
    font-size: 15px;
}

td {
    background-color: #ffffff;
    padding: 12px;
    text-align: center;
    font-size: 14px;
    color: #333;
    box-shadow: 0 1px 3px rgba(0, 0, 0, 0.05);
}

tr:hover td {
    background-color: #f2f8ff;
}

.status-badge {
    padding: 6px 12px;
    border-radius: 20px;
    font-weight: bold;
    display: inline-block;
}

.approved {
    background-color: #e3f2fd;
    color: #1565c0;
}

.rejected {
    background-color: #fdecea;
    color: #c62828;
}

.pending {
    background-color: #fff8e1;
    color: #8a6d3b;
}

input[type="submit"] {
    padding: 6px 12px;
    border: none;
    border-radius: 20px;
    background-color: #1e88e5;
    color: white;
    font-weight: bold;
    cursor: pointer;
    margin: 3px;
    transition: background-color 0.3s ease;
}

input[type="submit"]:hover {
    background-color: #1565c0;
}

.action-buttons form {
    display: inline;
}

em {
    color: #555;
}
</style>
</head>
<body>
    <div class="dashboard-container">
        <h2>Request of Passengers</h2> 
        <table>
            <tr>
                <th>Bid</th>
                <th>Tid</th>
                <th>Dcontact</th>
                <th>Bdate</th>
                <th>Pcontact</th>
                <th>Status</th>
                <th>Action</th>
            </tr>

            <%
                List<Booking> BookingList = (List<Booking>) request.getAttribute("bookingRequests");

                if (BookingList != null) {
                    for (Booking b : BookingList) {
                        String status = b.getStatus();
                        String statusClass = "pending";
                        if ("Approved".equalsIgnoreCase(status)) {
                            statusClass = "approved";
                        } else if ("Rejected".equalsIgnoreCase(status)) {
                            statusClass = "rejected";
                        }
            %>
            <tr>
                <td><%=b.getBid()%></td>
                <td><%=b.getTid()%></td>
                <td><%=b.getDcontact()%></td>
                <td><%=b.getBdate()%></td>
                <td><%=b.getPcontact()%></td>
                <td><span class="status-badge <%=statusClass%>"> <%=status%></span></td>
                <td class="action-buttons">
                    <%
                        if ("Pending".equalsIgnoreCase(b.getStatus())) {
                    %>
                    <form action="acceptBooking" method="get">
                        <input type="hidden" name="Bid" value="<%=b.getBid()%>" />
                        <input type="hidden" name="newStatus" value="Accept" />
                        <input type="submit" value="Accept" />
                    </form>
                    <form action="rejectBooking" method="post">
                        <input type="hidden" name="Bid" value="<%=b.getBid()%>" />
                        <input type="hidden" name="newStatus" value="Rejected" />
                        <input type="submit" value="Reject" />
                    </form> 
                    <%
                        } else {
                    %> 
                        <em>Confirm <%=b.getStatus()%></em> 
                    <%
                        }
                    %>
                </td>
            </tr>
            <%
                    }
                }
            %>
        </table>
    </div>
</body>
</html>
