<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <%@ include file="navBar.jsp" %>
    <title>Department Dash Board</title>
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

        .department-btn input {
            padding: 10px 20px;
            background-color: #5f6368;
            color: white;
            border: none;
            cursor: pointer;
            font-size: 16px;
            transition: background-color 0.3s ease;
        }

        .department-btn input:hover {
            background-color: #3c4246;
        }

        .department-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        .department-table th, .department-table td {
            padding: 12px 15px;
            text-align: left;
        }

        .department-table th {
            background-color: #2c3e50;
            color: #fff;
        }

        .department-table tr {
            border-bottom: 1px solid #ddd;
        }

        .department-table tr:hover {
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
            color: #5f6368;
        }

        .icon-button:hover {
            transform: scale(1.2);
        }

        .icon-button:hover i {
            color: #3c4246;
        }

        .icon-button.edit i {
            color: blue;
        }

        .icon-button.delete i {
            color: red;
        }

        .icon-button.edit:hover i {
            color: #0066cc;
        }

        .icon-button.delete:hover i {
            color: #cc0000;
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
        }

        .modal-content select {
            background-color: #fff;
            cursor: pointer;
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
            background-color: #bdc3c7;
            color: white;
        }

        .close-btn:hover {
            background-color: #95a5a6;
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
    function openModal(dptid, dptname, dptcode, dptdescription, dpthead) {
        document.getElementById("modal").style.display = "flex";
        document.getElementById("modal-dptid").value = dptid;
        document.getElementById("modal-dptname").value = dptname;
        document.getElementById("modal-dptcode").value = dptcode;
        document.getElementById("modal-dptdescription").value = dptdescription;
        document.getElementById("modal-dpthead").value = dpthead;
    }

    function closeModal() {
        document.getElementById("modal").style.display = "none";
    }

    function confirmDelete() {
        return confirm("Are you sure you want to delete this department?");
    }

    window.addEventListener('DOMContentLoaded', function () {
        document.querySelector('.modal-content form').addEventListener('submit', function (event) {
            document.querySelectorAll('.error-msg').forEach(el => el.remove());

            let isValid = true;

            const fields = [
                { id: 'modal-dptname', message: 'Department name is required' },
                { id: 'modal-dptcode', message: 'Department code is required' },
                { id: 'modal-dptdescription', message: 'Description is required' },
                { id: 'modal-dpthead', message: 'Head of Department is required' }
            ];

            fields.forEach(field => {
                const input = document.getElementById(field.id);
                if (input.value.trim() === '') {
                    const error = document.createElement('div');
                    error.className = 'error-msg';
                    error.textContent = field.message;
                    input.insertAdjacentElement('afterend', error);
                    isValid = false;
                }
            });

            if (!isValid) {
                event.preventDefault();
            }
        });
    });
    
    function filterTable() {
        const searchQuery = document.getElementById("searchInput").value.toLowerCase();
        const table = document.querySelector(".department-table tbody");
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
    <input type="text" id="searchInput" placeholder="Search departments..." onkeyup="filterTable()" />
</div>
    
        <h2>Department Dashboard</h2>
        <form action="add_department.jsp" method="get" class="department-btn">
            <input type="submit" value="Create New Department" />
        </form>
    </div>

    <table class="department-table">
        <thead>
        <tr>
            <th>Dpt. ID</th>
            <th>Dpt. Name</th>
            <th>Dpt. Code</th>
            <th>Description</th>
            <th>Head</th>
            <th>Action</th>
        </tr>
        </thead>
        <tbody>
        <c:if test="${empty departmentList}">
            <tr>
                <td colspan="6" style="text-align: center; font-weight: bold; color: #999;">
                    No data available
                </td>
            </tr>
        </c:if>
        <c:forEach var="department" items="${departmentList}">
            <tr>
                <td>${department.dptid}</td>
                <td>${department.dptname}</td>
                <td>${department.dptcode}</td>
                <td>${department.dptdescription}</td>
                <td>${department.dpthead}</td>
                <td class="action-buttons">

                    <button type="button" class="icon-button edit"
                            onclick="openModal('${department.dptid}', '${department.dptname}', '${department.dptcode}', '${department.dptdescription}', '${department.dpthead}')">
                        <i class="fas fa-edit"></i>
                    </button>
        
                    <form action="departmentdlt" method="post" onsubmit="return confirmDelete();" style="display:inline-block;">
                        <input type="hidden" name="dptid" value="${department.dptid}">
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
    <div class="modal-content">
        <form action="departmentupdate" method="post">
            <label for="modal-dptid">DPT ID:</label>
            <input type="text" readonly name="dptid" id="modal-dptid" />

            <label for="modal-dptname">Name:</label>
            <input type="text" name="dptname" id="modal-dptname" />

            <label for="modal-dptcode">Code:</label>
            <input type="text" name="dptcode" id="modal-dptcode" />

            <label for="modal-dptdescription">Description:</label>
            <input type="text" name="dptdescription" id="modal-dptdescription" />

            <label for="modal-dpthead">Head of Department:</label>
            <input type="text" name="dpthead" id="modal-dpthead" />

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
