<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <%@ include file="navBar.jsp" %>
    <title>Add Department</title>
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
        <h2>Create Department</h2>
        <form id="ticketForm" action="departmentinsert" method="post">

            <div class="form-group">
                <label for="dptname">Dpt. Name (Ex: HR/ SE):</label>
                <input type="text" id="dptname" name="dptname">
                <div class="error-msg" id="error-dptname"></div>
            </div>

            <div class="form-group">
                <label for="dptcode">Dpt. Code:</label>
                <input type="text" id="dptcode" name="dptcode">
                <div class="error-msg" id="error-dptcode"></div>
            </div>

            <div class="form-group">
                <label for="dptdescription">Dpt. Description:</label>
                <input type="text" id="dptdescription" name="dptdescription">
                <div class="error-msg" id="error-dptdescription"></div>
            </div>

            <div class="form-group">
                <label for="dpthead">Dpt. Head:</label>
                <input type="text" id="dpthead" name="dpthead">
                <div class="error-msg" id="error-dpthead"></div>
            </div>

            <div class="form-group">
                <input type="submit" value="Submit Department" class="submit-btn">
            </div>
        </form>
    </div>
</div>

<%@ include file="footer.jsp" %>

<script>
document.getElementById("ticketForm").addEventListener("submit", function (e) {
    let isValid = true;

    const errorElements = document.querySelectorAll(".error-msg");
    errorElements.forEach(el => el.textContent = "");

    const name = document.getElementById("dptname").value.trim();
    const code = document.getElementById("dptcode").value.trim();
    const description = document.getElementById("dptdescription").value.trim();
    const head = document.getElementById("dpthead").value.trim();

    if (name === "") {
        document.getElementById("error-dptname").textContent = "Department name is required.";
        isValid = false;
    }

    if (code === "") {
        document.getElementById("error-dptcode").textContent = "Department code is required.";
        isValid = false;
    }

    if (description === "") {
        document.getElementById("error-dptdescription").textContent = "Description is required.";
        isValid = false;
    }

    if (head === "") {
        document.getElementById("error-dpthead").textContent = "Department head is required.";
        isValid = false;
    }

    if (!isValid) {
        e.preventDefault(); 
    }
});
</script>

</body>
</html>
