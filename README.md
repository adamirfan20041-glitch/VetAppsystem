# VetAppSystem (Veterinary Appointment & Clinic Management System)

VetAppSystem is a Java / Jakarta EE web application built with JSP, Servlets, Maven, and Apache Derby for managing veterinary clinic appointments, pet owner loyalty points, and receptionist booking and payment workflows.

## Features

### Pet owner portal
- Account registration, login, and password recovery (`RegisterServlet`, `ForgotPwdServlet`, `ResetPwdServlet`)
- Appointment booking with pet details (`BookAppointmentServlet`, `bookAppointment.jsp`)
- View booking list, inspect appointment details, and cancel bookings (`BookingListServlet`, `BookingDetailsServlet`, `CancelBookingServlet`)
- Loyalty points dashboard and reward catalog (`PointsServlet`, `points.jsp`)
- Notification page (`notificationPage.jsp`)

### Receptionist portal
- Staff login (`receptionist/loginPage.jsp`)
- View and manage incoming bookings (`ManageBookingServlet`, `viewBooking_Receptionist.jsp`, `manageBooking_Receptionist.jsp`)
- Manage clinic payments and billing records (`ManagePaymentServlet`, `managePayment.jsp`)

## Tech stack

- **Backend:** Java 11, Jakarta EE 10 (Servlets, JSP), Maven (WAR packaging)
- **Database:** Apache Derby (JDBC: `jdbc:derby://localhost:1527/VAS`, tables including `PETOWNER`, `PETDETAIL`, `APPOINTMENT`)
- **Server:** GlassFish / Jakarta EE 10 compatible application server
- **Frontend:** JSP, HTML, CSS

## Project structure

```text
.
├── pom.xml                                # Maven configuration (Java 11, Jakarta EE 10)
├── nb-configuration.xml                   # NetBeans project settings
└── src/main/
    ├── java/com/vas/
    │   ├── controller/                    # Servlets (auth, bookings, payments, points)
    │   └── model/                         # Domain models (Booking, BookingReceptionist, Payment)
    ├── resources/META-INF/persistence.xml
    └── webapp/
        ├── css/                           # Stylesheets (style.css, login.css, payment.css)
        ├── petOwner/                      # Pet owner JSP views and UI assets
        ├── receptionist/                  # Receptionist JSP views
        └── WEB-INF/                       # Deployment descriptors (web.xml, glassfish-web.xml)
```

## Running locally

### Prerequisites

- JDK 11 or newer
- Apache Maven (or Apache NetBeans with Jakarta EE support)
- GlassFish 7 (Jakarta EE 10)
- Apache Derby (Java DB) running on `localhost:1527` with database `VAS`

### Build and deploy

1. Start Apache Derby on port `1527` and ensure the `VAS` database (with `PETOWNER`, `PETDETAIL`, and `APPOINTMENT` tables) is available.
2. Open the project in Apache NetBeans (or build from the command line):
   ```bash
   mvn clean package
   ```
3. Deploy the generated `target/VetAppSystem-1.0.war` to GlassFish and open the deployed context path in your browser.
