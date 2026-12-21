<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <%@ include file="navBar.jsp" %>
    <title>Ticket Dashboard</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet">

    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f9;
            margin: 0;
            padding: 0;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }

        .container {
            width: 80%;
            margin: 2% auto;
            padding: 20px;
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            flex-grow: 1;
        }

        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .header h2 {
            flex: 1;
            text-align: center;
            margin: 0;
        }

        .ticket-btn input {
            padding: 10px 20px;
            background-color: #5f6368;
            color: white;
            border: none;
            cursor: pointer;
            font-size: 16px;
            transition: background-color 0.3s ease;
        }

        .ticket-btn input:hover {
            background-color: #3c4246;
        }

        .ticket-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        .ticket-table th, .ticket-table td {
            padding: 12px 15px;
            text-align: left;
        }

        .ticket-table th {
            background-color: #2c3e50;
            color: #fff;
        }

        .ticket-table tr {
            border-bottom: 1px solid #ddd;
        }

        .ticket-table tr:hover {
            background-color: #f1f1f1;
        }

        .action-buttons {
            display: flex;
            gap: 10px;
        }

        .icon-button {
            cursor: pointer;
            border: none;
            background: none;
            padding: 5px;
            transition: transform 0.3s;
        }

        .icon-button i {
            font-size: 18px;
        }

        .edit-icon i {
            color: blue;
        }

        .edit-icon:hover i {
            color: #0056b3;
        }

        .delete-icon i {
            color: red;
        }

        .delete-icon:hover i {
            color: #a71d2a;
        }

        .icon-button:hover {
            transform: scale(1.2);
        }

        /* MODAL */
        .modal {
            display: none;
            position: fixed;
            z-index: 1;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            justify-content: center;
            align-items: center;
            background-color: rgba(0,0,0,0.4);
        }

        .modal-content {
            background-color: white;
            padding: 30px;
            border-radius: 10px;
            width: 400px;
            box-shadow: 0 0 10px rgba(0,0,0,0.2);
        }

        .modal-content label {
            font-weight: bold;
            margin-top: 10px;
            display: block;
        }

        .modal-content input[type="text"],
        .modal-content select {
            width: 100%;
            padding: 8px;
            margin: 8px 0;
            border: 1px solid #ccc;
            border-radius: 4px;
            font-size: 14px;
            box-sizing: border-box;
            transition: border-color 0.3s ease;
        }

        .modal-content select {
            background-color: #fff;
            cursor: pointer;
        }

        .modal-content input[type="text"]:focus,
        .modal-content select:focus {
            border-color: #007bff;
        }

        .modal-content .modal-actions {
            display: flex;
            justify-content: flex-end;
            gap: 10px;
            margin-top: 15px;
        }

        .modal-content .modal-actions button {
            padding: 8px 16px;
            cursor: pointer;
            border: none;
            border-radius: 4px;
        }

        .save-btn {
            background-color: #5f6368;
            color: white;
        }
        
        .save-btn:hover {
            background-color: #3c4246; 
        }

        .close-btn {
            background-color: #ccc;
        }

        .error-msg {
            color: red;
            font-size: 13px;
            margin-top: -5px;
            margin-bottom: 8px;
        }
        
        .search-bar {
            text-align: right;
        }

        .search-bar input {
            padding: 10px;
            font-size: 14px;
            width: 200px;
            border-radius: 4px;
            border: 1px solid #ccc;
            transition: border-color 0.3s ease;
        }

        .search-bar input:focus {
            border-color: #5f6368;
        }
    </style>

    <script>
        function openModal(ticketid, empid, ticketsubject, ticketdescription, empphone, dptid, dptname, empname) {
            document.getElementById("modal").style.display = "flex";
            document.getElementById("modal-ticketid").value = ticketid;
            document.getElementById("modal-empid").value = empid;
            document.getElementById("modal-empname").value = empname;
            document.getElementById("modal-ticketsubject").value = ticketsubject;
            document.getElementById("modal-ticketdescription").value = ticketdescription;
            document.getElementById("modal-empphone").value = empphone;
            document.getElementById("modal-dptid").value = dptid;
            document.getElementById("modal-dptname").value = dptname;
            document.getElementById("modal-priority-error").textContent = "";
        }

        function closeModal() {
            document.getElementById("modal").style.display = "none";
        }

        function validateModalForm() {
            let valid = true;

            const subject = document.getElementById("modal-ticketsubject");
            const description = document.getElementById("modal-ticketdescription");
            const phone = document.getElementById("modal-empphone");
            const dptid = document.getElementById("modal-dptid");

            document.getElementById("error-subject").textContent = "";
            document.getElementById("error-description").textContent = "";
            document.getElementById("error-phone").textContent = "";
            document.getElementById("error-dptid").textContent = "";

            if (!subject.value.trim()) {
                document.getElementById("error-subject").textContent = "Subject is required.";
                valid = false;
            }

            if (!description.value.trim()) {
                document.getElementById("error-description").textContent = "Description is required.";
                valid = false;
            }

            if (!phone.value.trim()) {
                document.getElementById("error-phone").textContent = "Phone number is required.";
                valid = false;
            } else if (!/^\d{10}$/.test(phone.value.trim())) {
                document.getElementById("error-phone").textContent = "Phone number must be 10 digits.";
                valid = false;
            }

            if (!dptid.value.trim()) {
                document.getElementById("error-dptid").textContent = "Department ID is required.";
                valid = false;
            }

            return valid;
        }
        
        function filterTable() {
            const searchQuery = document.getElementById("searchInput").value.toLowerCase();
            const table = document.querySelector(".ticket-table tbody");
            const rows = table.querySelectorAll("tr");

            rows.forEach(row => {
                let rowVisible = false;

                for (let i = 0; i < row.cells.length; i++) {
                    const cell = row.cells[i];
                    const cellText = cell.textContent.toLowerCase();
                    if (cellText.includes(searchQuery)) {
                        rowVisible = true;
                        break;  
                    }
                }

                if (rowVisible) {
                    row.style.display = "";
                } else {
                    row.style.display = "none";
                }
            });
        }
    </script>
</head>
<body>

<div class="container">
    <div class="header">
    <div class="search-bar">
            <input type="text" id="searchInput" placeholder="Search by ticket id..." onkeyup="filterTable()" />
        </div>
        <h2> Ticket Dashboard</h2>
        <form action="viewempdpt" method="post" class="ticket-btn">
            <input type="submit" value="Create New Ticket" />
        </form>
    </div>

    <table class="ticket-table">
        <thead>
        <tr>
            <th>Ticket ID</th>
            <th>Emp Name</th>
            <th>Subject</th>
            <th>Description</th>
            <th>Phone Number</th>
            <th>Dpt Name</th>
            <th>Action</th>
        </tr>
        </thead>
        <tbody>
        <c:if test="${empty tickettList}">
            <tr>
                <td colspan="7" style="text-align: center; font-weight: bold; color: #999;">
                    No data available
                </td>
            </tr>
        </c:if>
        <c:forEach var="ticket" items="${tickettList}">
            <tr>
                <td>${ticket.ticketid}</td>
                <td>${ticket.empname}</td>
                <td>${ticket.ticketsubject}</td>
                <td>${ticket.ticketdescription}</td>
                <td>${ticket.empphone}</td>
                <td>${ticket.dptname}</td>
                <td class="action-buttons">
                    <button type="button" class="icon-button edit-icon"
                            onclick="openModal('${ticket.ticketid}', '${ticket.empid}', '${ticket.ticketsubject}', '${ticket.ticketdescription}', '${ticket.empphone}', '${ticket.dptid}', '${ticket.dptname}', '${ticket.empname}')">
                        <i class="fas fa-edit"></i>
                    </button>
                    <form action="ticketdelete" method="post" style="display:inline-block;" 
                          onsubmit="return confirm('Are you sure you want to delete this ticket?');">
                        <input type="hidden" name="tickid" value="${ticket.ticketid}">
                        <button type="submit" class="icon-button delete-icon">
                            <i class="fas fa-trash-alt"></i>
                        </button>
                    </form>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</div>

<!-- Modal -->
<div id="modal" class="modal">
    <div class="modal-content">
        <form action="ticketupdate" method="post" onsubmit="return validateModalForm();">
            <label for="modal-ticketid">Ticket ID:</label>
            <input type="text" readonly name="ticketid" id="modal-ticketid" />

            
            <input type="text" hidden readonly name="empid" id="modal-empid" />
            <input type="text" hidden readonly name="dptid" id="modal-dptid" />
            
            <label for="modal-dptid">Emp Name</label>
<input type="text" readonly name="dptid" id="modal-empname" />
<div id="error-dptid" class="error-msg"></div>




<label for="modal-dptid">Dpt Name</label>
<input type="text" readonly name="dptid" id="modal-dptname" />
<div id="error-dptid" class="error-msg"></div>


            
            <label for="modal-ticketsubject">Subject:</label>
<input type="text" name="ticketsubject" id="modal-ticketsubject" />
<div id="error-subject" class="error-msg"></div>

<label for="modal-ticketdescription">Description:</label>
<input type="text" name="ticketdescription" id="modal-ticketdescription" />
<div id="error-description" class="error-msg"></div>

<label for="modal-empphone">Phone Number:</label>
<input type="text" name="empphone" id="modal-empphone" />
<div id="error-phone" class="error-msg"></div>



            <div id="modal-priority-error" class="error-msg"></div>

            <div class="modal-actions">
                <button type="submit" class="save-btn">Save</button>
                <button type="button" class="close-btn" onclick="closeModal()">Cancel</button>
            </div>
        </form>
    </div>
</div>

<%@ include file="footer.jsp" %>
</body>
</html>
