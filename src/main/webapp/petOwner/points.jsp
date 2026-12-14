<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    if (request.getAttribute("points") == null) {
        response.sendRedirect(request.getContextPath() + "/petOwner/points");
        return;
    }

    Integer points = (Integer) request.getAttribute("points");
    String username = (String) request.getAttribute("username");
    String email = (String) request.getAttribute("email");
    Boolean membershipStatus = (Boolean) request.getAttribute("membershipStatus");

    if (points == null) points = 0;
    if (username == null) username = "Guest";
    if (email == null) email = "Not available";
    if (membershipStatus == null) membershipStatus = false;
%>
<!DOCTYPE html>
<html>
<head>
    <title>Membership Points</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { font-family: 'Poppins', sans-serif; margin: 0; background: #f7f9fc; color: #333; }
        .points-page { padding: 50px 20px; max-width: 1200px; margin: auto; }
        .points-title { color: #ff7a3d; font-size: 36px; font-weight: 700; text-align: center; margin-bottom: 50px; }

        /* User Info */
        .user-info { background: linear-gradient(135deg, #ffecd2, #fcb69f); padding: 25px 30px; border-radius: 15px; box-shadow: 0 8px 25px rgba(0,0,0,0.1); text-align: center; margin-bottom: 50px; transition: transform 0.3s; }
        .user-info:hover { transform: translateY(-3px); }
        .user-info h3 { font-size: 26px; margin-bottom: 5px; font-weight: 600; }
        .user-info p { font-size: 16px; margin: 5px 0; color: #555; }
        .membership-badge { display: inline-block; padding: 7px 20px; border-radius: 25px; font-weight: 600; margin-top: 15px; box-shadow: 0 3px 10px rgba(0,0,0,0.1); }
        .premium-badge { background: #ffd700; color: #333; }
        .regular-badge { background: #9E9E9E; color: white; }

        /* Layout */
        .points-layout { display: flex; flex-wrap: wrap; gap: 40px; justify-content: center; align-items: flex-start; }
        .points-circle { flex: 0 0 300px; height: 300px; background: linear-gradient(135deg, #ff7a3d, #ff9e6d); border-radius: 50%; display: flex; flex-direction: column; justify-content: center; align-items: center; color: white; box-shadow: 0 12px 30px rgba(255, 122, 61, 0.4); transition: transform 0.3s; position: relative; }
        .points-circle:hover { transform: scale(1.05); }
        .points-number { font-size: 80px; font-weight: 700; line-height: 1; }
        .points-label { font-size: 22px; margin-top: 10px; opacity: 0.9; }
        .paw-decor { position: absolute; bottom: 25px; right: 25px; font-size: 28px; opacity: 0.3; }

        /* Rewards Panel */
        .rewards-panel { flex: 1; min-width: 300px; max-width: 600px; background: white; border-radius: 20px; padding: 30px; box-shadow: 0 10px 25px rgba(0,0,0,0.08); }
        .redeem-label { font-size: 26px; color: #ff7a3d; margin-bottom: 30px; display: flex; align-items: center; justify-content: center; gap: 12px; font-weight: 600; }

        /* Carousel Wrapper */
        .carousel-wrapper { 
            display: flex; 
            align-items: center; 
            gap: 10px; 
            margin-bottom: 5px; 
            position: relative; 
        }

        .rewards-carousel-container { flex: 1; overflow: hidden; position: relative; }
        
        .rewards-carousel { 
            display: flex; 
            gap: 20px; 
            overflow-x: auto; 
            scroll-behavior: smooth; 
            padding: 10px 5px; 
            scrollbar-width: none; 
            -ms-overflow-style: none; 
        }
        .rewards-carousel::-webkit-scrollbar { display: none; }

        .reward-card { 
            flex: 0 0 180px; 
            background: #fff9f5; 
            border-radius: 20px; 
            padding: 20px 15px; 
            text-align: center; 
            transition: transform 0.3s, box-shadow 0.3s; 
            box-shadow: 0 5px 15px rgba(0,0,0,0.05); 
            border: 1px solid #ffeadd;
        }
        .reward-card:hover { transform: translateY(-5px); box-shadow: 0 8px 20px rgba(0,0,0,0.12); }

        /* FIXED IMAGE SIZE */
        .reward-card img { 
            width: 100px; 
            height: 100px; 
            object-fit: contain; 
            margin-bottom: 15px; 
        }

        .reward-name { font-weight: 600; margin-bottom: 5px; color: #333; font-size: 15px; min-height: 44px; display: flex; align-items: center; justify-content: center; }
        .reward-points { color: #ff7a3d; font-weight: 700; background: rgba(255, 122, 61, 0.1); padding: 5px 10px; border-radius: 15px; display: inline-block; font-size: 14px; }

        .carousel-arrow { background: #ff7a3d; color: white; border: none; width: 40px; height: 40px; border-radius: 50%; cursor: pointer; font-size: 16px; display: flex; align-items: center; justify-content: center; transition: background 0.3s, transform 0.2s; z-index: 2; flex-shrink: 0; }
        .carousel-arrow:hover { background: #e5672f; transform: scale(1.1); }
        .carousel-arrow:disabled { background: #ccc; cursor: not-allowed; transform: none; }

        .rewards-panel p { color: #666; font-size: 15px; margin-top: 15px; }

        @media (max-width: 900px) {
            .points-layout { flex-direction: column; align-items: center; }
            .points-circle, .rewards-panel { width: 100%; max-width: 400px; }
        }
    </style>
</head>
<body>

<jsp:include page="header.jsp" />

<div class="points-page">
    <h1 class="points-title"><i class="fas fa-crown"></i> Membership Points</h1>

    <div class="user-info">
        <h3>Welcome, <%= username %>!</h3>
        <p>Email: <%= email %></p>
        <div class="membership-badge <%= membershipStatus ? "premium-badge" : "regular-badge" %>">
            <i class="fas <%= membershipStatus ? "fa-star" : "fa-user" %>"></i> 
        </div>
    </div>

    <div class="points-layout">
        <div class="points-circle">
            <div class="points-number"><%= points %></div>
            <div class="points-label">POINTS</div>
            <div class="paw-decor"><i class="fas fa-paw"></i></div>
        </div>

        <div class="rewards-panel">
            <div class="redeem-label"><i class="fas fa-gift"></i> Redeem Rewards</div>

            <div class="carousel-wrapper">
                <button class="carousel-arrow" id="prevBtn" onclick="moveCarousel(-1)"><i class="fas fa-chevron-left"></i></button>

                <div class="rewards-carousel-container">
                    <div class="rewards-carousel" id="rewardsCarousel">
                        
                        <div class="reward-card">
                            <img src="<%= request.getContextPath() %>/petOwner/toys.png" alt="Pet Toys">
                            <div class="reward-name">Pet Toy Bundle</div>
                            <div class="reward-points">50 POINTS</div>
                        </div>

                        <div class="reward-card">
                            <img src="<%= request.getContextPath() %>/petOwner/food.png" alt="Pet Food">
                            <div class="reward-name">Premium Pet Food</div>
                            <div class="reward-points">100 POINTS</div>
                        </div>

                        <div class="reward-card">
                            <img src="<%= request.getContextPath() %>/petOwner/bed.png" alt="Pet Bed">
                            <div class="reward-name">Cozy Pet Bed</div>
                            <div class="reward-points">150 POINTS</div>
                        </div>

                        <div class="reward-card">
                            <img src="<%= request.getContextPath() %>/petOwner/grooming.png" alt="Grooming Kit">
                            <div class="reward-name">Grooming Kit</div>
                            <div class="reward-points">80 POINTS</div>
                        </div>

                        <div class="reward-card">
                            <img src="<%= request.getContextPath() %>/petOwner/collar.png" alt="Pet Collar">
                            <div class="reward-name">Designer Collar</div>
                            <div class="reward-points">60 POINTS</div>
                        </div>

                        <div class="reward-card">
                            <img src="<%= request.getContextPath() %>/petOwner/treats.png" alt="Pet Treats">
                            <div class="reward-name">Deluxe Treats Pack</div>
                            <div class="reward-points">40 POINTS</div>
                        </div>

                    </div>
                </div>

                <button class="carousel-arrow" id="nextBtn" onclick="moveCarousel(1)"><i class="fas fa-chevron-right"></i></button>
            </div>
            
            <div style="text-align: center; margin-top: 30px; color: #666;">
                <p><i class="fas fa-info-circle"></i> Earn 10 points for every completed appointment!</p>
                <p>Visit our clinic to redeem your points.</p>
            </div>
        </div>
    </div>
</div>

<script>
document.addEventListener('DOMContentLoaded', function() {
    const carousel = document.getElementById('rewardsCarousel');
    const prevBtn = document.getElementById('prevBtn');
    const nextBtn = document.getElementById('nextBtn');
    
    let card = carousel.querySelector('.reward-card');
    let gap = 20;
    let cardWidth = card.offsetWidth + gap;
    
    let containerWidth = carousel.offsetWidth;
    let visibleCards = Math.floor(containerWidth / cardWidth) || 1;

    const totalCards = carousel.children.length;
    let maxIndex = Math.max(0, totalCards - visibleCards);
    let currentIndex = 0;
    
    function updateCarousel() {
        if (currentIndex < 0) currentIndex = 0;
        if (currentIndex > maxIndex) currentIndex = maxIndex;

        carousel.scrollTo({ left: currentIndex * cardWidth, behavior: 'smooth' });

        prevBtn.disabled = currentIndex === 0;
        prevBtn.style.opacity = currentIndex === 0 ? '0.5' : '1';
        
        nextBtn.disabled = currentIndex >= maxIndex;
        nextBtn.style.opacity = currentIndex >= maxIndex ? '0.5' : '1';
    }
    
    window.moveCarousel = function(direction) {
        currentIndex += direction;
        updateCarousel();
    }
    
    let autoScroll = setInterval(() => { 
        if(currentIndex >= maxIndex) currentIndex = 0;
        else currentIndex++;
        updateCarousel(); 
    }, 5000);
    
    carousel.parentElement.addEventListener('mouseenter', () => clearInterval(autoScroll));
    carousel.parentElement.addEventListener('mouseleave', () => { 
        autoScroll = setInterval(() => { 
            if(currentIndex >= maxIndex) currentIndex = 0;
            else currentIndex++;
            updateCarousel(); 
        }, 5000); 
    });
    
    window.addEventListener('resize', () => {
        cardWidth = card.offsetWidth + gap;
        containerWidth = carousel.offsetWidth;
        visibleCards = Math.floor(containerWidth / cardWidth) || 1;
        maxIndex = Math.max(0, totalCards - visibleCards);
        updateCarousel();
    });

    updateCarousel();
});
</script>
</body>
</html>
