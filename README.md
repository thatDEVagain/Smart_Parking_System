# Smart Parking Reservation System (ParkSmart IoT)

An enterprise-grade, full-stack **Smart Parking Reservation and Bay Management Platform** developed using **Java (JSP, Servlet, JDBC)**, **MySQL**, and **Apache Tomcat**, featuring **real-time ultrasonic bay telemetry**, **strict ACID booking conflict prevention**, **interactive slot map visualizers**, **admin analytics**, and a **modern dark-tech glassmorphic interface**.

---

## 1. Project Overview

The **Smart Parking Reservation System** solves urban parking congestion by allowing drivers to check parking slot availability in real-time and reserve a guaranteed bay before arriving at the parking structure. 

The application implements mathematical interval overlap validation (`NOT (end_time <= ? OR start_time >= ?)`) paired with database row-level locking (`SELECT ... FOR UPDATE`) to ensure zero double-bookings, even during concurrent reservation spikes.

---

## 2. Technology Stack

- **Frontend**:
  - HTML5 & Semantic Elements
  - Vanilla CSS3 + Modern Dark-Tech Design Tokens (Double-Bezel cards, glassmorphism, pulsing status indicators)
  - Bootstrap 5.3
  - JavaScript (ES6+) for client validation and real-time slot filtering
  - Chart.js for Admin occupancy and booking trend analytics
- **Backend**:
  - Java 21 (Jakarta EE 10 / Servlet 6.0)
  - Java Server Pages (JSP)
  - Java Database Connectivity (JDBC)
  - Cryptographic SHA-256 password hashing with salt
  - MVC Architecture (Model, View, Controller, DAO, Util, Filter)
- **Database**:
  - MySQL 8.0 / MariaDB 10.4
- **Web Application Server**:
  - Apache Tomcat 10.1 (Tomcat 10.1.56 configured)

---

## 3. Core Features

### User Module (Driver Portal)
1. **Registration & Secure Login**: Real-time validation for email/username uniqueness, password confirmation, vehicle plate, and vehicle class.
2. **Driver Dashboard**: Live count of available bays, active stall hold banner with direct access to digital pass, quick actions, and trip history.
3. **Interactive Parking Slot Explorer**: Filter stalls by floor level (Ground Floor, 1st Floor, 2nd Floor, VIP Deck), vehicle class (Car, EV, Bike), and wing/area with real-time color indicators:
   - **Green**: Available for immediate booking.
   - **Amber**: Reserved hold.
   - **Blue**: Vehicle physically parked (Occupied).
   - **Red**: Sensor calibration / Maintenance.
4. **Guaranteed Slot Reservation**: Pre-arrival stall booking with automated conflict checking, time window selection, and notes.
5. **Printable Digital Parking Pass**: Unique reservation code (e.g., `RES-2026-XXXXX`), QR code placeholder for barrier scanning, and one-click PDF print receipt.
6. **Active Pass Tracker**: Monitor arrival deadlines and one-click cancellation with automated stall release back to the available pool.
7. **Booking History**: Chronological audit trail of completed, active, and cancelled parking trips.
8. **Driver Profile Management**: Update full name, email, phone number, default vehicle plate, and password.

### Admin Module (Operations Center)
1. **Privileged Authentication**: Dedicated operator portal with session guard.
2. **Operations Dashboard**: Real-time KPI counters (Total bays, available bays, occupied bays, active holds, registered drivers, completed trips) and an interactive Chart.js doughnut chart.
3. **Parking Bay CRUD**: Add new parking stalls, edit bay specifications, delete unreserved stalls, and override bay states (`Available`, `Occupied`, `Reserved`, `Maintenance`).
4. **Reservation Management**: Real-time search by keyword, filter by status or date, and update trip progress (e.g. check-in arriving vehicle or mark trip completed to release bay).
5. **Driver Directory**: View all registered drivers, registered vehicles, contact numbers, and enrollment dates.
6. **Analytics & Reports**: 7-day booking cadence bar chart, vehicle fleet distribution pie chart, and facility health summary.

---

## 4. Default Test Credentials

| Role | Username | Email | Password |
|---|---|---|---|
| **Administrator** | `admin` | `admin@smartparking.com` | `Admin@123` |
| **Driver 1 (Car)** | `john_doe` | `john@example.com` | `User@123` |
| **Driver 2 (EV)** | `sarah_smith` | `sarah@example.com` | `User@123` |
| **Driver 3 (Bike)** | `alex_rider` | `alex@example.com` | `User@123` |

---

## 5. Project Folder Structure

```
smartparkingreservation/
├── database/
│   └── smart_parking.sql              # Database schema & sample seed data
├── src/
│   └── main/
│       └── java/
│           └── com/smartparking/
│               ├── controller/        # Servlets (Login, Register, Logout, Slot, Reservation, Admin, Profile, Report)
│               ├── dao/               # Data Access Objects (UserDAO, AdminDAO, ParkingSlotDAO, ReservationDAO)
│               ├── filter/            # AuthFilter (Session guard & role-based route protection)
│               ├── model/             # Entities (User, Admin, ParkingSlot, Reservation, DashboardStats)
│               └── util/              # Utilities (DBConnection, PasswordUtil, DateTimeUtil)
├── webapp/
│   ├── WEB-INF/
│   │   ├── classes/                   # Compiled .class files
│   │   ├── lib/                       # mysql-connector-j-8.0.33.jar
│   │   └── web.xml                    # Deployment descriptor & error routing
│   ├── css/
│   │   ├── style.css                  # Modern dark-tech theme, double-bezel cards, badges
│   │   └── dashboard.css              # Sidebars, KPI metric cards, digital pass styling
│   ├── js/
│   │   ├── app.js                     # Client form validations, dynamic slot filter, modal alerts
│   │   └── chart-config.js            # Chart.js initialization for admin analytics
│   ├── images/                        # Photorealistic smart-city IoT parking visual assets
│   │   ├── hero/                      # Homepage hero visual
│   │   ├── auth/                      # Login and registration visuals
│   │   ├── dashboard/                 # Dashboard previews
│   │   ├── parking/                   # Sensors, parking overview, EV bays
│   │   └── reservation/               # Digital pass and booking visuals
│   ├── includes/
│   │   ├── header.jsp                 # Reusable HTML head & stylesheet imports
│   │   ├── navbar.jsp                 # Dynamic public & driver navigation bar
│   │   ├── admin-navbar.jsp           # Admin portal navigation & sidebar
│   │   ├── footer.jsp                 # Professional footer with status telemetry
│   │   └── alerts.jsp                 # Flash message notification banners
│   ├── index.jsp                      # Landing page with live metrics and featured bays
│   ├── login.jsp                      # Driver login page
│   ├── register.jsp                   # Driver registration page
│   ├── admin-login.jsp                # Dedicated admin console login
│   ├── about.jsp                      # About smart parking IoT system
│   ├── contact.jsp                    # Helpdesk & 24/7 support inquiry page
│   ├── available-slots.jsp            # Real-time slot explorer with live filter
│   ├── reserve-slot.jsp               # Slot booking form with ACID conflict prevention
│   ├── reservation-confirmation.jsp   # Digital pass & printable receipt
│   ├── reservation-status.jsp         # Active reservation tracker & cancellation
│   ├── booking-history.jsp            # Driver past trips log
│   ├── profile.jsp                    # Driver profile & password update
│   ├── admin-dashboard.jsp            # Admin operations console
│   ├── manage-slots.jsp               # Admin parking bay CRUD & status override
│   ├── add-slot.jsp                   # Provision new parking bay
│   ├── edit-slot.jsp                  # Edit existing parking bay
│   ├── reservations.jsp               # Master reservation log
│   ├── users.jsp                      # Driver directory
│   ├── reports.jsp                    # Analytics & BI charts
│   ├── 404.jsp                        # Custom 404 page
│   └── 500.jsp                        # Custom 500 server error page
├── compile.bat                        # Automated Java compilation script
├── deploy.bat                         # Automated deploy script to Tomcat webapps
├── run.bat                            # Single-click run script
└── README.md                          # Documentation
```

---

## 6. Prerequisites

- **Java Development Kit (JDK)**: JDK 17 or JDK 21
- **Database Server**: MySQL 8.0+ or MariaDB 10.4+ (Running on port 3306)
- **Web Application Server**: Apache Tomcat 10.1+ (configured for `C:\apache-tomcat-10.1.56` or your preferred Tomcat directory)

---

## 7. Database Setup Instructions

1. Start your MySQL service (e.g. through MySQL Windows Service or XAMPP Control Panel).
2. Open a terminal or PowerShell and import `database/smart_parking.sql`:

```powershell
Get-Content database\smart_parking.sql | & "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u root
```
*(Or via MySQL CLI: `mysql -u root -p < database/smart_parking.sql`)*

3. This creates the database `smart_parking`, sets up the 4 tables (`users`, `admins`, `parking_slots`, `reservations`), and seeds 22 initial parking stalls across multiple floors, sample drivers, and an admin.

### Database Credentials Configuration
Database connection settings are centralized in `src/main/java/com/smartparking/util/DBConnection.java`:
- Host: `localhost`
- Port: `3306`
- Database: `smart_parking`
- Default User: `root`
- Default Password: `""` (empty)

To use custom credentials, you can set system environment variables (`DB_USER`, `DB_PASS`, `DB_HOST`, `DB_PORT`) without modifying code.

---

## 8. Deployment & Running the Application

You can run the application separately for the **Public/Driver Portal** and the **Administrator Portal**, or run both together:

### Option 1: Run Public & Driver Portal
Double-click `run-public.bat` (or run in PowerShell):
```powershell
.\run-public.bat
```
- **Target URL**: [http://localhost:8080/smartparking/](http://localhost:8080/smartparking/)
- **Default Test Driver**: `john_doe` / `User@123`
- Automatically compiles, deploys, starts Tomcat (if not running), and opens the driver reservation interface.

### Option 2: Run Administrator Operations Console
Double-click `run-admin.bat` (or run in PowerShell):
```powershell
.\run-admin.bat
```
- **Target URL**: [http://localhost:8080/smartparking/admin-login.jsp](http://localhost:8080/smartparking/admin-login.jsp)
- **Default Admin**: `admin` / `Admin@123`
- Automatically compiles, deploys, starts Tomcat (if not running), and opens the admin control console.

### Option 3: Interactive System Launcher
Double-click `run.bat` (or run in PowerShell):
```powershell
.\run.bat
```
Provides an interactive menu:
```
  [1] Public and Driver Portal   (http://localhost:8080/smartparking/)
  [2] Admin Operations Console  (http://localhost:8080/smartparking/admin-login.jsp)
  [3] Run Both Portals Simultaneously
  [4] Exit
```

---

## 9. Application URLs

- **Public & Driver Portal**: [http://localhost:8080/smartparking/](http://localhost:8080/smartparking/)
- **Live Available Bays Explorer**: [http://localhost:8080/smartparking/slots](http://localhost:8080/smartparking/slots)
- **Driver Login**: [http://localhost:8080/smartparking/login.jsp](http://localhost:8080/smartparking/login.jsp)
- **Driver Registration**: [http://localhost:8080/smartparking/register.jsp](http://localhost:8080/smartparking/register.jsp)
- **Reserve a Bay**: [http://localhost:8080/smartparking/reserve](http://localhost:8080/smartparking/reserve)
- **Administrator Login**: [http://localhost:8080/smartparking/admin-login.jsp](http://localhost:8080/smartparking/admin-login.jsp)
- **Admin Command Dashboard**: [http://localhost:8080/smartparking/admin/dashboard](http://localhost:8080/smartparking/admin/dashboard)
- **Admin Reports & BI**: [http://localhost:8080/smartparking/admin/reports](http://localhost:8080/smartparking/admin/reports)

---

## 10. Verification & Test Workflow

1. **Driver Flow**:
   - Navigate to [http://localhost:8080/smartparking/login.jsp](http://localhost:8080/smartparking/login.jsp).
   - Log in with username `john_doe` and password `User@123`.
   - On the Driver Dashboard, click **Reserve Stall**.
   - Select stall `G-01`, set today's date, and a future time window (e.g. 15:00 to 17:00).
   - Submit the form: You will be redirected to the **Digital Parking Pass** with your unique code (e.g., `RES-2026-XXXXX`).
   - Click **Print / Save PDF Pass** to view the printable receipt.
   - Go to **My Reservations** (`/reservation/status`) to view your active hold, or click **Cancel Reservation** to immediately release the bay.

2. **Booking Conflict Prevention Test**:
   - Open an incognito window and log in as `sarah_smith` (`User@123`).
   - Try to book the exact same stall (`G-01`) on the same date for an overlapping time (e.g. 15:30 to 16:30).
   - The server-side transaction engine rejects the submission with a clear warning: *"Booking Conflict: Slot G-01 is already reserved during that time window"*.

3. **Admin Flow**:
   - Navigate to [http://localhost:8080/smartparking/admin-login.jsp](http://localhost:8080/smartparking/admin-login.jsp).
   - Log in with `admin` and `Admin@123`.
   - On the Admin Dashboard, inspect the live KPI cards and the utilization doughnut chart.
   - Click **Manage Parking Slots** to override any stall's status (e.g. switch to *Maintenance* or *Available*).
   - Click **All Reservations** to check in arriving vehicles or mark bookings completed.
   - Click **Analytics & Reports** to inspect weekly trends and vehicle distribution charts.
