<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>PawPal Vet Clinic - Home</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">

    <style>
        body {
            margin: 0;
            font-family: 'Poppins', sans-serif;
            background-color: #f2f2ef;
            color: #f0743e;
            text-align: center;
        }

        h1.clinic-title {
            font-size: 3rem;
            margin: 40px 0 20px;
            color: #f0743e;
            text-shadow: 0 3px 10px rgba(0,0,0,0.1);
        }

        /* Carousel */
        .hero-carousel {
            position: relative;
            width: 90%;
            max-width: 1200px;
            height: 600px;
            margin: 0 auto 60px;
            overflow: hidden;
            border-radius: 20px;
            box-shadow: 0 15px 30px rgba(0,0,0,0.1);
            background-color: #f2f2ef;
        }

        .carousel-slides {
            display: flex;
            transition: transform 0.8s ease-in-out;
            height: 100%;
        }

        .carousel-slide {
            min-width: 100%;
            height: 100%;
            background-size: cover;
            background-position: center;
            border-radius: 20px;
        }

        .carousel-btn {
            position: absolute;
            top: 50%;
            transform: translateY(-50%);
            background: rgba(255,255,255,0.5);
            color: #f0743e;
            border: none;
            padding: 18px 22px;
            font-size: 28px;
            cursor: pointer;
            border-radius: 50%;
            z-index: 10;
            transition: all 0.3s ease;
            backdrop-filter: blur(6px);
        }

        .carousel-btn:hover {
            background: rgba(255,255,255,0.8);
            transform: translateY(-50%) scale(1.1);
        }

        .prev { left: 30px; }
        .next { right: 30px; }

        /* Book button */
        .book-container {
            text-align: center;
            margin-bottom: 60px;
        }

        .book-btn {
            display: inline-block;
            background: #f0743e;
            color: #fff;
            padding: 20px 50px;
            font-size: 20px;
            text-decoration: none;
            border-radius: 50px;
            font-weight: 700;
            box-shadow: 0 8px 20px rgba(240,116,62,0.4);
            transition: all 0.3s ease;
        }

        .book-btn:hover {
            transform: translateY(-5px) scale(1.05);
            box-shadow: 0 12px 25px rgba(240,116,62,0.5);
        }

        .book-btn i {
            margin-right: 10px;
        }

        /* Responsive */
        @media(max-width: 992px) {
            h1.clinic-title { font-size: 2.5rem; }
            .hero-carousel { height: 500px; }
            .book-btn { padding: 15px 40px; font-size: 18px; }
        }

        @media(max-width: 600px) {
            h1.clinic-title { font-size: 2rem; }
            .hero-carousel { height: 400px; }
            .carousel-btn { padding: 12px 16px; font-size: 22px; }
            .book-btn { padding: 12px 30px; font-size: 16px; }
        }
    </style>
</head>
<body>

<jsp:include page="header.jsp" />

<h1 class="clinic-title">PawPal Vet Clinic</h1>

<div class="hero-carousel">
    <div class="carousel-slides" id="heroCarousel">
        <div class="carousel-slide" style="background-image:url('<%= request.getContextPath() %>/petOwner/cat_home.png');"></div>
        <div class="carousel-slide" style="background-image:url('<%= request.getContextPath() %>/petOwner/cuties.png');"></div>
        <div class="carousel-slide" style="background-image:url('<%= request.getContextPath() %>/petOwner/dog.png');"></div>
    </div>

    <button class="carousel-btn prev" onclick="prevSlide()">❮</button>
    <button class="carousel-btn next" onclick="nextSlide()">❯</button>
</div>

<div class="book-container">
    <a href="bookAppointment.jsp" class="book-btn">
        <i class="fas fa-plus"></i> Book an appointment now!
    </a>
</div>

<script>
    let current = 0;
    const slides = document.getElementById('heroCarousel');
    const totalSlides = slides.children.length;

    function update() {
        slides.style.transform = 'translateX(-' + (current * 100) + '%)';
    }

    function nextSlide() {
        current = (current + 1) % totalSlides;
        update();
    }

    function prevSlide() {
        current = (current - 1 + totalSlides) % totalSlides;
        update();
    }

    setInterval(nextSlide, 5000);
</script>

</body>
</html>
