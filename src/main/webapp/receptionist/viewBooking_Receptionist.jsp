<!DOCTYPE html>
<html>
<head>
    <title>View Booking</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            background-color: #fafafa;
        }

         .navbar {
            background-color: #fdf8ee;
            padding: 15px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid #eee;
        }

        .nav-links a {
            margin: 0 20px;
            text-decoration: none;
            font-weight: bold;
            color: #ff7a3d;
        }

        /* CONTENT */
        .content {
            padding: 40px;
        }

        h2 {
            margin-bottom: 20px;
        }

        .box {
            background: #fff;
            padding: 25px;
            border-radius: 6px;
            width: 60%;
        }

        .row {
            margin-bottom: 10px;
        }

        .label {
            font-weight: bold;
            width: 200px;
            display: inline-block;
        }

        
        .PENDING { color: #e67e22; font-weight: bold; }
        .ACCEPTED { color: #27ae60; font-weight: bold; }
        .REJECTED { color: #c0392b; font-weight: bold; }

        /* BUTTONS */
        .actions {
            margin-top: 25px;
        }

        .actions a {
            padding: 10px 20px;
            margin-right: 15px;
            text-decoration: none;
            color: #fff;
            border-radius: 4px;
            font-weight: bold;
        }

        .accept {
            background-color: #27ae60;
        }

        .reject {
            background-color: #c0392b;
        }
    </style>
</head>

<body>

<!-- NAVBAR -->
<div class="navbar">
    <div class="nav-links">
        <a href="#">Appointments</a>
        <a href="#">Notifications</a>
        <a href="#">Membership Points</a>
        <a href="#">Logout</a>
    </div>  </div>

<div class="content">

   <h2 style="color:#e67e22;">VIEW APPOINTMENT BOOKING DETAILS</h2>


    <div class="box">

        <div class="row"><span class="label">Name:</span> Norain Binti Ali</div>
        <div class="row"><span class="label">Contact:</span> +60-134041925</div>
        <div class="row"><span class="label">Pet Name:</span> Raja</div>
        <div class="row"><span class="label">Animal:</span> Dog</div>
        <div class="row"><span class="label">Breed:</span> Poodle</div>
        <div class="row"><span class="label">Weight:</span> 3kg</div>
        <div class="row"><span class="label">Gender:</span> Male</div>
        <div class="row"><span class="label">Age:</span> 1 year</div>
        <div class="row"><span class="label">Service:</span> Neuter/Spay</div>
        <div class="row"><span class="label">Date:</span> 28/12/2025</div>
        <div class="row"><span class="label">Time:</span> 9:00 p.m.</div>
        <div class="row"><span class="label">STATUS:</span> <span class="PENDING">PENDING</span></div>

        <div class="actions">
            <a href="#" class="accept">ACCEPT</a>
            <a href="#" class="reject">REJECT</a>
        </div>

    </div>

</div>

</body>
</html>
