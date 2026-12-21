<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="ISO-8859-1">
    <style>
        body {
            margin: 0;
            font-family: Verdana, sans-serif;
            background-color: #1a1a1a;    
        }

        header {
    		display: flex;
    		align-items: center;
    		justify-content: space-between;
    		background: linear-gradient(90deg, #111111, #2a2a2a);
    		padding: 10px 40px;
}


        #text-logo {
            font-size: 30px;
            font-weight: bold;
            font-family: 'Verdana', sans-serif;
            background: linear-gradient(90deg, #999, #ccc);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            letter-spacing: 2px;
        }

        #text-logo::after {
            content: "NestWest";
            position: absolute;
            top: 0;
            left: 0;
            z-index: -1;
            filter: blur(8px);
            background: linear-gradient(90deg, #999, #ccc);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        #n_bar {
            list-style: none;
            display: flex;
            gap: 30px;
            margin: 0;
            padding: 0;
            align-items: center;
        }

        #n_bar li a {
            text-decoration: none;
            color: #e0e0e0;
            font-size: 16px;
            font-weight: 500;
            transition: color 0.3s ease, background-color 0.3s ease;
            padding: 8px 12px;
            border-radius: 4px;
        }

        #n_bar li a:hover {
            background-color: #333;
            color: #ffffff;
        }

        #b1, #b2 {
            margin-left: 10px;
            background-color: #333;
            border: none;
            padding: 8px 16px;
            border-radius: 4px;
        }

        #b1 a, #b2 a {
            color: white;
            text-decoration: none;
        }

        .profile-wrapper {
            position: relative;
            display: inline-block;
        }

        #profile {
            height: 60px;
            width: 60px;
            border-radius: 50%;
            cursor: pointer;
            border: 2px solid #666;
        }

        .profile-dropdown {
            position: absolute;
            top: 60px;
            right: 0;
            background-color: #222;
            border-radius: 6px;
            display: none;
            flex-direction: column;
            min-width: 180px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.5);
            z-index: 1000;
        }

        .profile-dropdown a {
            padding: 12px 16px;
            color: #ddd;
            text-decoration: none;
            font-size: 14px;
        }

        .profile-dropdown a:hover {
            background-color: #444;
        }

        .show {
            display: flex;
        }
    </style>
</head>
<body>

    <header>
        <span id="text-logo">StaffLink</span>

        <ul id="n_bar">
            <li><a href="#">Home</a></li>
            <li><a href="staffview">Staff</a></li>
            <li><a href="departmentall">Department</a></li>
            <li><a href="ticketview">Ticket</a></li>
            <li><a href="salaryview">Salary</a></li>
        </ul>

        <div class="profile-wrapper">
            <img src="images/profile.png" id="profile" alt="PROFILE">
            <div class="profile-dropdown" id="dropdown">
                <a href="#">My Profile</a>
                <a href="staffview">Staff</a>
                <a href="departmentall">Department</a>
                <a href="ticketview">Ticket</a>
                <a href="salaryview">Salary</a>
                <a href="login.jsp">Log Out</a>
            </div>
        </div>
    </header>

    <script>
        const profile = document.getElementById('profile');
        const dropdown = document.getElementById('dropdown');

        profile.addEventListener('click', (e) => {
            e.stopPropagation(); 
            dropdown.classList.toggle('show');
        });

        window.addEventListener('click', () => {
            dropdown.classList.remove('show');
        });

        dropdown.addEventListener('click', (e) => {
            e.stopPropagation();
        });
    </script>

</body>
</html>
