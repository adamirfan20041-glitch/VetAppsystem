<%@ page contentType="text/html;charset=UTF-8"%>
<!DOCTYPE html>
<head>
    <title>Notification Page</title>
    <link rel="stylesheet" href="../css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        h1{
            color:#f57c2c; 
            font-size:2rem; 
            display:flex; 
            align-items:center; 
            gap:10px;
        }
        
        .notification-container{
            padding: 10px;
        }
        .notification-box{
            background-color: rgb(223, 223, 223);
            border: 3px solid black;
            padding: 10px;
            border-radius: 10px;
            display: flex;
            height: 40px;
        }
        .notification-box:hover{
            cursor: pointer;
        }
        .notification-box .preview-text{
            margin-left: 10px;
        }
        .logo-bell{
            width: 40px;
            height: 40px;
            border-radius: 50%;
            flex-shrink: 0;          /* prevent shrinking in flex layout */
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .logo-bell img{
            width: 100%;
            height: 100%;
            object-fit: contain;
        }
        .preview-text{
            display: flex;
            flex-direction: column;   /* stack vertically */
            margin-left: 10px;
            width: 95%;
        }
        
        .content{
            filter: blur(0px);
            transition: 0.2s;
            pointer-events: auto;
        }
        .containerload {
                background: #cc6825;
                padding: 15px 20px;
                width: 35%;
                min-height: 10rem;
                border-radius: 2rem;
                box-shadow: 0 0 25px 0 black;
                position: fixed; /* Changed to fixed for overlay */
                top: 50%; /* Center vertically */
                left: 50%; /* Center horizontally */
                transform: translate(-50%, -50%); /* Adjust position to center */
                z-index: 1;
                visibility: hidden;
        }
        .date-time, .message{
            color: white;
        }
        .message{
            padding-bottom: 5rem;
        }
        .containerload button{
            border-radius: 3rem;
            padding: .5rem;
            position: absolute;
            bottom: 10%;
        }
        .containerload button:hover{
            cursor: pointer;
            background: grey;
            transition: 0.2s;

        }
    </style>
</head>
<body>
    <div class="containerload">
        <div class="date-time">
            <span class="date">Date : 3rd January 2026</span><br>
            <span class="time">Time : 5:45 p.m.</span>
        </div><br>
        <p class="message">Your message here receive bla bla bla</p><br>
        <button class="backBtn" onclick="disableLoad(this)">Back</button>
    </div>
    
    <div class="content">  
        <!--INCLUDE HEADER -->
        <jsp:include page="header.jsp" />

        <!--Container for notification-->
        <div style="padding: 40px 80px;">
            <h1 style="color:#f57c2c; font-size:2rem; display:flex; align-items:center; gap:10px;">
                <i class="fas fa-paw"></i>Notifications List
            </h1>
            <div class="notification-container">
                <div class="notification-box" onclick="enableLoad()">
                    <div class="logo-bell"><img src="bell.png"></div>
                    <div class="preview-text">
                        <div class="text"><b>Hello Customer! Pleased to inform you that your booking has been approved</b></div>
                        <div class="time">Just Now</div>
                    </div>
                    <div class="logo-arrow"><b>></b></div>
                </div>
            </div>
            <div class="notification-container">
                <div class="notification-box" onclick="enableLoad()">
                    <div class="logo-bell"><img src="bell.png"></div>
                    <div class="preview-text">
                        <div class="text"><b>Hello Customer! Pleased to inform you that your booking has been approved</b></div>
                        <div class="time">5 Days Ago</div>
                    </div>
                    <div class="logo-arrow"><b>></b></div>
                </div>
            </div>
            <div class="notification-container">
                <div class="notification-box" onclick="enableLoad()">
                    <div class="logo-bell"><img src="bell.png"></div>
                    <div class="preview-text">
                        <div class="text"><b>Hello Customer! Sadly to inform you that your booking request has been declined.</b></div>
                        <div class="time">10 Days Ago</div>
                    </div>
                    <div class="logo-arrow"><b>></b></div>
                </div>
            </div>
            <div class="notification-container">
                <div class="notification-box" onclick="enableLoad()">
                    <div class="logo-bell"><img src="bell.png"></div>
                    <div class="preview-text">
                        <div class="text"><b>Welcome! Thank you for registering with us. Stay tuned to receive more updates.</b></div>
                        <div class="time">1 Month Ago</div>
                    </div>
                    <div class="logo-arrow"><b>></b></div>
                </div>
            </div>
        </div>
    </div>
    <script>
        function enableLoad() {
            var containers = document.getElementsByClassName("containerload");
            for (var i = 0; i < containers.length; i++) {
                containers[i].style.visibility = "visible";
            }
            
            var backBtns = document.getElementsByClassName("backBtn");
            for (var i = 0; i < backBtns.length; i++) {
                backBtns[i].style.display = "inline-block";
            }

            
            var content = document.getElementsByClassName("content");
            for (var i = 0; i < content.length; i++) {
                content[i].style.filter = "blur(10px)";
            }
            
            var content = document.getElementsByClassName("content");
            for (var i = 0; i < content.length; i++) {
                content[i].style.filter = "blur(10px)";
                content[i].style.pointerEvents = "none";
            }
            
        }
        
        function disableLoad(btn) {
            // Remove blur
            var content = document.getElementsByClassName("content");
            for (var i = 0; i < content.length; i++) {
                content[i].style.filter = "blur(0px)";
                content[i].style.pointerEvents = "auto";
            }

            // Hide container
            var containers = document.getElementsByClassName("containerload");
            for (var i = 0; i < containers.length; i++) {
                containers[i].style.visibility = "hidden";
            }
            btn.style.display = "none";
        }
    </script>
</body>
