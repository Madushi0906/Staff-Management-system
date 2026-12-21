<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <%@ include file="navBar.jsp" %>
    <title>Salary Dashboard</title>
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

        .salary-btn input {
            padding: 10px 20px;
            background-color: #5f6368;
            color: white;
            border: none;
            cursor: pointer;
            font-size: 16px;
            transition: background-color 0.3s ease;
        }

        .salary-btn input:hover {
            background-color: #3c4246;
        }

        .salary-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        .salary-table th, .salary-table td {
            padding: 12px 15px;
            text-align: left;
        }

        .salary-table th {
            background-color: #2c3e50;
            color: #fff;
        }

        .salary-table tr {
            border-bottom: 1px solid #ddd;
        }

        .salary-table tr:hover {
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

        .icon-button.edit i {
            color: blue; 
            font-size: 18px;
        }

        .icon-button.delete i {
            color: red; 
            font-size: 18px;
        }

        .icon-button:hover {
            transform: scale(1.2);
        }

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

        .salary-modal-content {
            background-color: white;
            padding: 30px;
            border-radius: 10px;
            width: 400px;
            box-shadow: 0 0 10px rgba(0,0,0,0.2);
        }

        .salary-modal-content label {
            font-weight: bold;
            margin-top: 10px;
            display: block;
        }

        .salary-modal-content input[type="text"], input[type="number"],
        .salary-modal-content select {
            width: 100%;
            padding: 8px;
            margin: 8px 0;
            border: 1px solid #ccc;
            border-radius: 4px;
            font-size: 14px;
            box-sizing: border-box;
            transition: border-color 0.3s ease;
        }

        .salary-modal-content select {
            background-color: #fff;
            cursor: pointer;
        }

        .salary-modal-content input[type="text"]:focus, input[type="number"]:focus,
        .salary-modal-content select:focus {
            border-color: #007bff;
        }

        .salary-modal-actions {
            display: flex;
            justify-content: flex-end;
            gap: 10px;
            margin-top: 15px;
        }

        .salary-modal-actions button {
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

        .search-container {
            display: flex;
            align-items: center;
            margin-bottom: 20px;
        }

        .search-container input {
            padding: 10px;
            font-size: 14px;
            width: 300px;
            margin-right: 20px;
            border-radius: 4px;
            border: 1px solid #ccc;
        }

        .notification {
            position: fixed;
            top: 20px;
            right: 20px;
            background-color: #28a745;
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
        function openModal(salid, empid, basicsalary, ot, toatlsal, empname) {
            document.getElementById("modal").style.display = "flex";
            document.getElementById("modal-salid").value = salid;
            document.getElementById("modal-empid").value = empid;
            document.getElementById("modal-basicsalary").value = basicsalary;
            document.getElementById("modal-ot").value = ot;
            document.getElementById("modal-toatlsal").value = toatlsal;
            document.getElementById("modal-empname").value = empname;
            calculateModalTotalSalary();

            document.getElementById("basic-error").textContent = "";
            document.getElementById("ot-error").textContent = "";
        }

        function closeModal() {
            document.getElementById("modal").style.display = "none";
        }

        function calculateModalTotalSalary() {
            const basic = parseFloat(document.getElementById("modal-basicsalary").value) || 0;
            const ot = parseFloat(document.getElementById("modal-ot").value) || 0;
            const total = basic + (ot * 1000);
            document.getElementById("modal-toatlsal").value = total.toFixed(2);
        }

        document.addEventListener("DOMContentLoaded", function() {
            document.getElementById("modal-basicsalary").addEventListener("input", calculateModalTotalSalary);
            document.getElementById("modal-ot").addEventListener("input", calculateModalTotalSalary);

            document.querySelector("#modal form").addEventListener("submit", function(event) {
                const basic = document.getElementById("modal-basicsalary").value.trim();
                const ot = document.getElementById("modal-ot").value.trim();

                let hasError = false;

                document.getElementById("basic-error").textContent = "";
                document.getElementById("ot-error").textContent = "";

                if (basic === "" || isNaN(basic) || parseFloat(basic) < 0) {
                    document.getElementById("basic-error").textContent = "Please enter a valid Basic Salary.";
                    hasError = true;
                }

                if (ot === "" || isNaN(ot) || parseFloat(ot) < 0) {
                    document.getElementById("ot-error").textContent = "Please enter a valid OT (number of hours).";
                    hasError = true;
                }

                if (hasError) {
                    event.preventDefault();
                }
            });
        });
        
        function confirmDelete() {
            return confirm("Are you sure you want to delete this salary record?");
        }
        
        function filterTable() {
            const searchQuery = document.getElementById("searchInput").value.toLowerCase();
            const table = document.querySelector(".salary-table tbody");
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
            <input type="text" id="searchInput" placeholder="Search by emp name..." onkeyup="filterTable()" />
        </div>
        <h2>Salary Dashboard</h2>
        <form action="viewempinsertpage" method="post" class="salary-btn">
            <input type="submit" value="Create New Salary" />
        </form>
    </div>

    <table class="salary-table">
        <thead>
        <tr>
            <th>Salary ID</th>
            <th>EMP ID</th>
            <th>EMP Name</th>
            <th>Basic Salary</th>
            <th>OT (hours)</th>
            <th>Total Salary</th>
            <th>Action</th>
        </tr>
        </thead>
        <tbody>
        <c:if test="${empty salaryList}">
            <tr>
                <td colspan="7" style="text-align: center; font-weight: bold; color: #999;">
                    No data available
                </td>
            </tr>
        </c:if>
        <c:forEach var="salary" items="${salaryList}">
            <tr>
                <td>${salary.salid}</td>
                <td>${salary.empid}</td>
                <td>${salary.empName}</td>
                <td>${salary.basicsalary}</td>
                <td>${salary.ot}</td>
                <td>${salary.toatlsal}</td>
                <td class="action-buttons">
                    <button type="button" class="icon-button edit"
                            onclick="openModal('${salary.salid}', '${salary.empid}', '${salary.basicsalary}', '${salary.ot}', '${salary.toatlsal}', '${salary.empName}')">
                        <i class="fas fa-edit"></i>
                    </button>
                    <form action="salarydelete" method="post" style="display:inline-block;" onsubmit="return confirmDelete();">
    <input type="hidden" name="salid" value="${salary.salid}">
    <button type="submit" class="icon-button delete">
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
    <div class="salary-modal-content">
        <form action="salaryupdate" method="post">
            <label for="modal-salid">Salary ID:</label>
            <input type="text" readonly name="salid" id="modal-salid" />

            <label for="modal-empid">EMP ID:</label>
            <input type="text" readonly name="empid" id="modal-empid" />

            <label for="modal-empname">EMP Name:</label>
            <input type="text" readonly name="empname" id="modal-empname" />

            <label for="modal-basicsalary">Basic Salary:</label>
            <input type="number" name="basicsalary" id="modal-basicsalary" />
            <div id="basic-error" class="error-msg"></div>

            <label for="modal-ot">OT (Hours):</label>
            <input type="number" name="ot" id="modal-ot" />
            <div id="ot-error" class="error-msg"></div>

            <label for="modal-toatlsal">Total Salary:</label>
            <input type="text" name="toatlsal" id="modal-toatlsal" readonly />

            <div class="salary-modal-actions">
                <button type="submit" class="save-btn">Save</button>
                <button type="button" class="close-btn" onclick="closeModal()">Cancel</button>
            </div>
        </form>
    </div>
</div>

<%@ include file="footer.jsp" %>
</body>
</html>
