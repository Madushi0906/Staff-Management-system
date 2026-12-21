<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="navBar.jsp" %>
    <title>Add Ticket</title>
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
            padding: 20px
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

        input[type="text"],
        	[type="number"], textarea, select {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box;
            font-size: 14px;
            background-color: #f9f9f9;
        }

        input[type="text"]:focus,[type="number"]:focus, textarea:focus, select:focus {
            border-color: #4CAF50;
            outline: none;
            background-color: #fff;
        }

        textarea {
            resize: vertical;
            min-height: 100px;
        }

        .submit-btn {
            background-color: #5f6368;
            color: white;
            border: none;
            padding: 12px 20px;
            font-size: 16px;
            cursor: pointer;
            border-radius: 4px;
            width: 100%;
        }

        .submit-btn:hover {
            background-color: #3d3d5c;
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
        <h2>Create Ticket</h2>
        <form id="ticketForm" action="ticketinsert" method="post" novalidate>

            <div class="form-group">
                <label for="empid">Employee:</label>
                <select id="empid" name="empid">
                    <option value="">-- Select Employee --</option>
                    <c:forEach var="pro" items="${profilelList}">
                        <option value="${pro.empid}">${pro.empid} - ${pro.empname}</option>
                    </c:forEach>
                </select>
                <div class="error-msg" id="empid-error"></div>
            </div>

            <div class="form-group">
                <label for="ticketsubject">Subject:</label>
                <input type="text" id="ticketsubject" name="ticketsubject">
                <div class="error-msg" id="subject-error"></div>
            </div>

            <div class="form-group">
                <label for="ticketdescription">Description:</label>
                <input type="text" id="ticketdescription" name="ticketdescription">
                <div class="error-msg" id="description-error"></div>
            </div>

            <div class="form-group">
                <label for="empphone">Phone Number:</label>
                <input type="number" id="empphone" name="empphone">
                <div class="error-msg" id="phone-error"></div>
            </div>

            <div class="form-group">
                <label for="dptid">Department:</label>
                <select id="dptid" name="dptid">
                    <option value="">-- Select Department --</option>
                    <c:forEach var="dpt" items="${departmentList}">
                        <option value="${dpt.dptid}">${dpt.dptid} - ${dpt.dptname}</option>
                    </c:forEach>
                </select>
                <div class="error-msg" id="dptid-error"></div>
            </div>

            <div class="form-group">
                <input type="submit" value="Submit Ticket" class="submit-btn">
            </div>
        </form>
    </div>
</div>

<script>
document.getElementById("ticketForm").addEventListener("submit", function(event) {
    let isValid = true;

    const empId = document.getElementById("empid").value.trim();
    const subject = document.getElementById("ticketsubject").value.trim();
    const description = document.getElementById("ticketdescription").value.trim();
    const phone = document.getElementById("empphone").value.trim();
    const dptId = document.getElementById("dptid").value.trim();

    document.getElementById("empid-error").textContent = "";
    document.getElementById("subject-error").textContent = "";
    document.getElementById("description-error").textContent = "";
    document.getElementById("phone-error").textContent = "";
    document.getElementById("dptid-error").textContent = "";

    if (!empId) {
        document.getElementById("empid-error").textContent = "Please select an employee.";
        isValid = false;
    }

    if (!subject) {
        document.getElementById("subject-error").textContent = "Subject is required.";
        isValid = false;
    }

    if (!description) {
        document.getElementById("description-error").textContent = "Description is required.";
        isValid = false;
    }

    if (!phone) {
        document.getElementById("phone-error").textContent = "Phone number is required.";
        isValid = false;
    } else if (!/^\d{10}$/.test(phone)) {
        document.getElementById("phone-error").textContent = "Phone number must be 10 digits.";
        isValid = false;
    }

    if (!dptId) {
        document.getElementById("dptid-error").textContent = "Please select a department.";
        isValid = false;
    }

    if (!isValid) {
        event.preventDefault(); 
    }
});
</script>

<%@ include file="footer.jsp" %>
</body>
</html>
