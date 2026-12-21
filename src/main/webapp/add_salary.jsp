<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <%@ include file="navBar.jsp" %>
    <title>Add Salary</title>
    <style>
        html, body {
            height: 100%;
            margin: 0;
            font-family: 'Arial', sans-serif;
        }

        body {
            background-color: #f4f7fa;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .content-wrapper {
            flex: 1;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .ticket-form-container {
            background: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 600px;
            position: relative;
        }

        h2 {
            text-align: center;
            color: #333;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            font-size: 14px;
            color: #555;
            font-weight: bold;
        }

        input[type="text"], [type="number"],  textarea, select {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box;
            font-size: 14px;
            background-color: #f9f9f9;
        }

        input[type="text"]:focus, [type="number"]:focus, textarea:focus, select:focus {
            border-color: #4CAF50;
            outline: none;
            background-color: #fff;
        }

        textarea {
            resize: vertical;
            min-height: 100px;
        }

        .submit-btn {
            background-color: #3a8dde;
            color: white;
            border: none;
            padding: 12px 20px;
            font-size: 16px;
            cursor: pointer;
            border-radius: 4px;
            width: 100%;
        }

        .submit-btn:hover {
            background-color: #4d88ff;
        }

        .form-group select {
            cursor: pointer;
        }

        .error-msg {
            color: red;
            font-size: 13px;
            margin-top: 5px;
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

        @keyframes fadeout {
            0% { opacity: 1; }
            80% { opacity: 1; }
            100% { opacity: 0; display: none; }
        }
    </style>
</head>
<body>

<div class="content-wrapper">
    <div class="ticket-form-container">
        <h2>Create Salary</h2>
        <form id="salaryForm" action="salaryinsert" method="post">
            <div class="form-group">
                <label for="empid">Emp ID:</label>
                <select id="empid" name="empid">
    <option value="" disabled selected>Select an employee</option>
    <c:forEach var="pro" items="${profilelList}">
        <option value="${pro.empid}">${pro.empid} - ${pro.empname}</option>
    </c:forEach>
</select>

                <div class="error-msg" id="error-empid"></div>
            </div>

            <div class="form-group">
                <label for="basicsalary">Basic Salary:</label>
                <input type="number" id="basicsalary" name="basicsalary">
                <div class="error-msg" id="error-basicsalary"></div>
            </div>

            <div class="form-group">
                <label for="ot">OT (hours):</label>
                <input type="number" id="ot" name="ot" value="0" min="0">
                <div class="error-msg" id="error-ot"></div>
            </div>

            <div class="form-group">
                <label for="toatlsal">Total Salary:</label>
                <input type="text" id="toatlsal" name="toatlsal" readonly>
            </div>

            <div class="form-group">
                <input type="submit" value="Submit Salary" class="submit-btn">
            </div>
        </form>
    </div>
</div>

<script>
    const basicSalaryInput = document.getElementById('basicsalary');
    const otInput = document.getElementById('ot');
    const totalSalaryInput = document.getElementById('toatlsal');

    function calculateTotalSalary() {
        const basicSalary = parseFloat(basicSalaryInput.value) || 0;
        const otHours = parseFloat(otInput.value) || 0;
        const otRate = 1000;
        const total = basicSalary + (otHours * otRate);
        totalSalaryInput.value = total.toFixed(2);
    }

    basicSalaryInput.addEventListener('input', calculateTotalSalary);
    otInput.addEventListener('input', calculateTotalSalary);

    document.getElementById('salaryForm').addEventListener('submit', function (e) {
        let valid = true;

        document.getElementById('error-basicsalary').textContent = '';
        document.getElementById('error-ot').textContent = '';
        document.getElementById('error-empid').textContent = '';

        const basic = basicSalaryInput.value.trim();
        const ot = otInput.value.trim();
        const empid = document.getElementById('empid').value;

        if (empid === "") {
            document.getElementById('error-empid').textContent = 'Please select an employee.';
            valid = false;
        }

        if (basic === '' || isNaN(basic) || parseFloat(basic) <= 0) {
            document.getElementById('error-basicsalary').textContent = 'Please enter a valid basic salary.';
            valid = false;
        }

        if (ot === '' || isNaN(ot) || parseFloat(ot) < 0) {
            document.getElementById('error-ot').textContent = 'Please enter a valid OT value (0 or more).';
            valid = false;
        }

        if (!valid) {
            e.preventDefault();
        }
    });
</script>

<%@ include file="footer.jsp" %>
</body>
</html>
