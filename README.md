# Handmade Heavens StyleMate

A full-stack e-commerce platform for handmade fashion,
traditional accessories and personalized products.

## Technology Stack

| Layer | Technologies |
|---|---|
| Frontend | HTML5, CSS3, JavaScript |
| Backend | Java 25, Spring Boot |
| Security | Spring Security, CSRF, RBAC |
| Database | MySQL 8.0 |
| ORM | Hibernate, Spring Data JPA |
| Build Tool | Maven |
| Version Control | Git, GitHub |

## Customer Features

- Customer registration and authentication
- Product catalogue and category filtering
- Product variants and size selection
- Shopping cart and wishlist
- Customer profile management
- Multiple delivery addresses
- Checkout and Cash on Delivery
- Order history and tracking
- Order cancellation
- Personalized customization requests

## Administrator Features

- Administrative dashboard
- Product management
- Inventory management
- Customer management
- Order management
- Payment management
- Shipment management
- Customization management
- Store settings

## System Architecture

Frontend -> REST API -> Spring Boot -> MySQL

## Database

Relational database design with 23 tables supporting
customer accounts, products, inventory, orders,
payments, shipments and customization requests.

## Project Structure

- frontend/ - Customer and administrator interfaces
- backend/ - Spring Boot application and REST APIs
- database/ - Database scripts

## Local Setup

Configure MySQL database credentials using environment
variables before starting the backend.

Backend:
    cd backend
    .\mvnw.cmd spring-boot:run

Frontend:
    cd frontend
    python -m http.server 5500

## Project Status

Under active development.

Core modules have been implemented.
Database authentication troubleshooting, frontend integration
and end-to-end testing are in progress.

## Future Enhancements

- AI-powered virtual try-on
- Personalized recommendations
- Online payment integration
- Live courier tracking
- Cloud deployment
- Advanced analytics

## Developer

D Pushpanjali Giri

B.Tech - Computer Science and Engineering

Kuppam Engineering College

