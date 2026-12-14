<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Manage Personal Booking</title>
    <link rel="stylesheet" href="../css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>

        /* ===== CONTENT ===== */
        .content {
            padding: 40px 80px;
        }

        h2 {
            margin-bottom: 25px;
        }

        /* ===== FORM BOX ===== */
        .form-box {
            background-color: #fff;
            padding: 30px;
            width: 75%;
            border-radius: 6px;
            box-shadow: 0px 0px 10px 0px;
        }

        /* ===== TWO COLUMN GRID ===== */
        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 25px 30px;
        }

        .field {
            display: flex;
            flex-direction: column;
        }
        
        .field input:focus{
            background: white;
            transition:0.3s;
        }
        
        .field select:focus{
            background: white;
            transition:0.3s;
        }

        label {
            margin-bottom: 6px;
            font-weight: bold;
        }

        input, select {
            height: 44px;
            padding: 10px;
            border: none;
            border-radius: 4px;
            background-color: #9ab2d4;
            box-sizing: border-box;
            outline: 1px solid black;
        }

        /* ===== BUTTON ===== */
        .btn-area {
            display: flex;
            justify-content: flex-end;
        }
        
        .btn-area button{
            color: white;
        }

        .btn-book {
            margin-top: 30px;
            padding: 14px;
            width: 20%;
            background-color: #9fd39f;
            border: none;
            border-radius: 4px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            color: #666;
        }

        .btn-book:hover {
            background-color: #86c686;
        }
    </style>
</head>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Make Booking</title>

    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>

<body>

<jsp:include page="header.jsp" />

<div class="content">

    <h2>Book Appointment Now!</h2>

    <div class="form-box">
        <form action="<%= request.getContextPath() %>/BookAppointmentServlet" method="post">

            <div class="form-grid">

                <div class="field">
                    <label>Owner Name</label>
                    <input type="text" name="ownerName" required>
                </div>

                <div class="field">
                    <label>Contact Number</label>
                    <input type="text" name="contactNum" required>
                </div>

                <div class="field">
                    <label>Pet Name</label>
                    <input type="text" name="petName" required>
                </div>

                <div class="field">
                    <label>Pet Type</label>
                    <input type="text" name="animal" required>
                </div>

                <div class="field">
                    <label>Pet Age</label>
                    <input type="number" name="age" required>
                </div>

                <div class="field">
                    <label>Pet Gender</label>
                    <select name="gender" required>
                        <option value="Male">Male</option>
                        <option value="Female">Female</option>
                    </select>
                </div>

                <div class="field">
                    <label>Breed</label>
                    <input type="text" name="breed">
                </div>

                <div class="field">
                    <label>Pet Weight (kg)</label>
                    <input type="number" step="0.01" name="weight">
                </div>

                <!-- ✅ SERVICE FIELD -->
                <div class="field">
                    <label>Choose Service</label>
                    <select name="service" required>
                        <option value="">-- Select Service --</option>
                        <option value="Consultation">Consultation</option>
                        <option value="Vaccination">Vaccination</option>
                        <option value="Neuter / Spay">Neuter / Spay</option>
                        <option value="Grooming">Grooming</option>
                        <option value="Other">Other</option>
                    </select>
                </div>

                <div class="field">
                    <label>Date & Time</label>
                    <input type="datetime-local" name="datetime" required>
                </div>

            </div>

            <div class="btn-area">
                <button type="submit" class="btn-book">
                    Book Appointment
                </button>
            </div>

        </form>
    </div>

</div>

</body>
</html>
