<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="navBar.jsp" %>
    <title>Add Staff Profile</title>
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
         	 [type="number"],
         		textarea, select {
            	width: 100%;
            	padding: 10px;
            	border: 1px solid #ccc;
            	border-radius: 4px;
            	box-sizing: border-box;
            	font-size: 14px;
            	background-color: #f9f9f9;
        }

        input[type="text"]:focus, 
        	 [type="number"]:focus,
         		textarea:focus, select:focus {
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
    <script>
    function validateForm(event) {
        var name = document.getElementById("empname").value;
        var email = document.getElementById("empemail").value;
        var phone = document.getElementById("empphone").value;
        var designation = document.getElementById("empdesignation").value;

        var errorMsgs = document.getElementsByClassName("error-msg");
        for (var i = 0; i < errorMsgs.length; i++) {
            errorMsgs[i].innerHTML = "";
        }

        var isValid = true;

        if (name === "") {
            document.getElementById("nameError").innerHTML = "Name is required.";
            isValid = false;
        }

        if (email === "") {
            document.getElementById("emailError").innerHTML = "Email is required.";
            isValid = false;
        } else {

            var emailPattern = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;
            if (!emailPattern.test(email)) {
                document.getElementById("emailError").innerHTML = "Please enter a valid email address.";
                isValid = false;
            }
        }

        if (phone === "") {
            document.getElementById("phoneError").innerHTML = "Phone number is required.";
            isValid = false;
        } else {

            var phonePattern = /^\d{10}$/;
            if (!phonePattern.test(phone)) {
                document.getElementById("phoneError").innerHTML = "Please enter a valid phone number with exactly 10 digits.";
                isValid = false;
            }
        }

        if (designation === "") {
            document.getElementById("designationError").innerHTML = "Designation is required.";
            isValid = false;
        }

        if (!isValid) {
            event.preventDefault(); 
        }
    }

    </script>
</head>
<body>

<div class="content-wrapper">
    <div class="ticket-form-container">
        <h2>Create Staff Profile</h2>
        <form id="ticketForm" action="staffadd" method="post" onsubmit="validateForm(event)">

            <div class="form-group">
                <label for="empname">Name:</label>
                <input type="text" id="empname" name="empname" >
                <div id="nameError" class="error-msg"></div>
            </div>

            <div class="form-group">
                <label for="empemail">Email:</label>
                <input type="text" id="empemail" name="empemail" >
                <div id="emailError" class="error-msg"></div>
            </div>

            <div class="form-group">
                <label for="empphone">Phone Number:</label>
                <input type="number" id="empphone" name="empphone" >
                <div id="phoneError" class="error-msg"></div>
            </div>

            <div class="form-group">
                <label for="empdesignation">Designation:</label>
                <input type="text" id="empdesignation" name="empdesignation" >
                <div id="designationError" class="error-msg"></div>
            </div>

            <div class="form-group">
                <input type="submit" value="Submit Profile" class="submit-btn">
            </div>
        </form>
    </div>
</div>

<%@ include file="footer.jsp" %>
</body>
</html>
