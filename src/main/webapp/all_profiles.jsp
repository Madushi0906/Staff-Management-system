<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <%@ include file="navBar.jsp" %>
    <title>Staff Dashboard</title>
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

        .staff-container {
            width: 80%;
            margin: 2% auto;
            padding: 20px;
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            flex-grow: 1;
        }

        .staff-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .staff-header h2 {
            flex: 1;
            text-align: center;
            margin: 0;
            color: #333;
        }

        .profile-btn input {
            padding: 10px 20px;
            background-color: #5f6368;
            color: white;
            border: none;
            cursor: pointer;
            font-size: 16px;
            transition: background-color 0.3s ease;
        }

        .profile-btn input:hover {
            background-color: #3c4246;
        }

        .staff-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        .staff-table th, .staff-table td {
            padding: 12px 15px;
            text-align: left;
        }

        .staff-table th {
            background-color: #2c3e50;
            color: #fff;
        }

        .staff-table tr {
            border-bottom: 1px solid #ddd;
        }

        .staff-table tr:nth-child(even) {
            background-color: #f9fafb;
        }

        .staff-table tr:nth-child(odd) {
            background-color: #ffffff;
        }

        .staff-table tr:hover {
            background-color: #f1f2f5;
        }

        .status-container {
            display: flex;
            align-items: center;
        }

        .status {
            width: 12px;
            height: 12px;
            border-radius: 50%;
            background-color: green;
            animation: blink 1s infinite step-start;
            margin-right: 8px;
        }

        @keyframes blink {
            0% { background-color: green; }
            50% { background-color: #009900; }
            100% { background-color: green; }
        }

        .status-text {
            font-size: 14px;
            font-weight: bold;
            color: green;
        }

        .profile-action-buttons {
            display: flex;
            gap: 10px;
        }

        .profile-icon-button {
            cursor: pointer;
            border: none;
            background: none;
            padding: 5px;
            transition: transform 0.3s;
        }

        .profile-icon-button i {
            font-size: 18px;
            color: #5f6368;
        }

        .profile-icon-button:hover {
            transform: scale(1.2);
        }

        .profile-icon-button:hover i {
            color: #3c4246;
        }

        .profile-icon-button.edit i {
            color: blue;
        }

        .profile-icon-button.delete i {
            color: red;
        }

        .profile-icon-button.edit:hover i {
            color: #0066cc;
        }

        .profile-icon-button.delete:hover i {
            color: #cc0000;
        }

        .profile-modal {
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

        .profile-modal-content {
            background-color: white;
            padding: 30px;
            border-radius: 10px;
            width: 400px;
            box-shadow: 0 0 10px rgba(0,0,0,0.2);
        }

        .profile-modal-content label {
            font-weight: bold;
            margin-top: 10px;
            display: block;
        }

        .profile-modal-content input[type="text"],
        .profile-modal-content select {
            width: 100%;
            padding: 8px;
            margin: 8px 0;
            border: 1px solid #ccc;
            border-radius: 4px;
            font-size: 14px;
            box-sizing: border-box;
            transition: border-color 0.3s ease;
        }

        .profile-modal-content select {
            background-color: #fff;
            cursor: pointer;
        }

        .profile-modal-content input[type="text"]:focus,
        .profile-modal-content select:focus {
            border-color: #5f6368;
        }

        .modal-actions {
            display: flex;
            justify-content: flex-end;
            gap: 10px;
            margin-top: 15px;
        }

        .modal-actions button {
            padding: 8px 16px;
            cursor: pointer;
            border: none;
            border-radius: 4px;
        }

        .profile-save-btn {
            background-color: #5f6368;
            color: white;
        }

        .profile-save-btn:hover {
            background-color: #3c4246;
        }

        .profile-close-btn {
            background-color: #bdc3c7;
            color: white;
        }

        .profile-close-btn:hover {
            background-color: #95a5a6;
        }

        .profile-error-msg {
            color: red;
            font-size: 12px;
            margin-top: 5px;
        }

        .profile-modal-content input[type="text"]:invalid {
            border-color: red;
        }

        .notification {
            position: fixed;
            top: 20px;
            right: 20px;
            background-color: #27ae60;
            color: white;
            padding: 15px 20px;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0,0,0,0.2);
            z-index: 1000;
            font-size: 14px;
            animation: fadeout 4s forwards;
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

        @keyframes fadeout {
            0% { opacity: 1; }
            80% { opacity: 1; }
            100% { opacity: 0; display: none; }
        }
    </style>

<script>
function openModal(empid, empname, empemail, empphone, empdesignation) {
    document.getElementById("modal").style.display = "flex";
    document.getElementById("modal-empid").value = empid;
    document.getElementById("modal-empname").value = empname;
    document.getElementById("modal-empemail").value = empemail;
    document.getElementById("modal-empphone").value = empphone;
    document.getElementById("modal-empdesignation").value = empdesignation;
}

function closeModal() {
    document.getElementById("modal").style.display = "none";
}

function validateUpdateForm() {
    const empName = document.getElementById("modal-empname").value;
    const empEmail = document.getElementById("modal-empemail").value;
    const empPhone = document.getElementById("modal-empphone").value;
    const empDesignation = document.getElementById("modal-empdesignation").value;

    let isValid = true;

    document.getElementById("modal-empname-error").innerHTML = "";
    document.getElementById("modal-empemail-error").innerHTML = "";
    document.getElementById("modal-empphone-error").innerHTML = "";
    document.getElementById("modal-empdesignation-error").innerHTML = "";

    if (!empName) {
        isValid = false;
        document.getElementById("modal-empname-error").innerHTML = "Name is required.";
    }
    if (!empEmail) {
        isValid = false;
        document.getElementById("modal-empemail-error").innerHTML = "Email is required.";
    }
    if (!empPhone) {
        isValid = false;
        document.getElementById("modal-empphone-error").innerHTML = "Phone number is required.";
    }
    if (!empDesignation) {
        isValid = false;
        document.getElementById("modal-empdesignation-error").innerHTML = "Designation is required.";
    }

    return isValid;
}

function filterTable() {
    const searchQuery = document.getElementById("searchInput").value.toLowerCase();
    const table = document.querySelector(".staff-table tbody");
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


function confirmDelete() {
    return confirm("Are you sure you want to delete this staff profile?");
}
</script>

</head>
<body>

<div class="staff-container">
    <div class="staff-header">
    <div class="search-bar">
            <input type="text" id="searchInput" placeholder="Search by name..." onkeyup="filterTable()" />
        </div>
        <h2>Staff Dashboard</h2>
        <form action="add_staff_profile.jsp" method="get" class="profile-btn">
            <input type="submit" value="Create New Profile" />
        </form>     
    </div>

<% String error = (String) request.getAttribute("errorMessage");
   if (error != null) { %>
    <div style="color: red;"><%= error %></div>
<% } %>

    <table class="staff-table">
        <thead>
        <tr>
            <th>Emp ID</th>
            <th>Name</th>
            <th>Email</th>
            <th>Contact</th>
            <th>Designation</th>
            <th>Action</th>
        </tr>
        </thead>
        <tbody>
        <c:if test="${empty profileList}">
            <tr>
                <td colspan="6" style="text-align: center; font-weight: bold; color: #999;">
                    No data available
                </td>
            </tr>
        </c:if>
        <c:forEach var="profile" items="${profileList}">
            <tr>
                <td>${profile.empid}</td>
                <td>${profile.empname}</td>
                <td>${profile.empemail}</td>
                <td>${profile.empphone}</td>
                <td>${profile.empdesignation}</td>
                <td class="profile-action-buttons">
                    <button type="button" class="profile-icon-button edit" 
                        onclick="openModal('${profile.empid}', '${profile.empname}', '${profile.empemail}', '${profile.empphone}', '${profile.empdesignation}')">
                        <i class="fas fa-edit"></i>
                    </button>
                    <form action="staffdlt" method="post" onsubmit="return confirmDelete();" style="display:inline-block;">
                        <input type="hidden" name="empId" value="${profile.empid}">
                        <button type="submit" class="profile-icon-button delete">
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
<div id="modal" class="profile-modal">
    <div class="profile-modal-content">
        <form action="staffupdate" method="post" onsubmit="return validateUpdateForm()">
            <label for="modal-empid">Employee ID:</label>
            <input type="text" readonly name="empid" id="modal-empid" />

            <label for="modal-empname">Name:</label>
            <input type="text" name="empname" id="modal-empname" />
            <div id="modal-empname-error" class="profile-error-msg"></div>

            <label for="modal-empemail">Email:</label>
            <input type="text" name="empemail" id="modal-empemail" />
            <div id="modal-empemail-error" class="profile-error-msg"></div>

            <label for="modal-empphone">Phone Number:</label>
            <input type="text" name="empphone" id="modal-empphone" />
            <div id="modal-empphone-error" class="profile-error-msg"></div>

            <label for="modal-empdesignation">Designation:</label>
            <input type="text" name="empdesignation" id="modal-empdesignation" />
            <div id="modal-empdesignation-error" class="profile-error-msg"></div>

            <div class="modal-actions">
                <button type="submit" class="profile-save-btn">Save</button>
                <button type="button" class="profile-close-btn" onclick="closeModal()">Cancel</button>
            </div>
        </form>
    </div>
</div>

<%@ include file="footer.jsp" %>
</body>
</html>
