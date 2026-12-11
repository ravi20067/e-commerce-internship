![Animation - 1742301538266](https://github.com/user-attachments/assets/6e4849a9-2d94-49d0-9071-3b93bc6ca51b)

# ShopSphere — Full-Stack E-Commerce Platform

A **scalable, modular, and secure** full-stack e-commerce web application built with **Spring Boot, Hibernate ORM, Spring Security, MySQL, and JSP + Bootstrap 5**. ShopSphere provides a complete storefront for customers (with search, category filtering, shopping cart, and checkout) alongside a dedicated Admin Portal for managing inventory, categories, and users.

---

## Key Features

### Customer Storefront
- **Modern Responsive UI:** Built with Bootstrap 5.3, Font Awesome 6, and a custom design system (`style.css`) featuring a hero banner, product cards, stock badges, and clean navigation.
- **Search & Category Filtering:** Filter products by category pills or search by product name and description directly from the storefront or catalog view.
- **Persistent Shopping Cart:** Add products to your cart, adjust item quantities, remove items, view live cart item badges, and complete checkout (automatically updating product stock levels).
- **User Authentication & Profile Management:** Secure registration and login with BCrypt password hashing, plus an account profile page to update email, password, and delivery address.

### Admin Portal
- **KPI Dashboard (`/admin/Dashboard`):** Real-time overview cards showing total products, categories, registered customers, and low-stock alerts (`<= 10` units).
- **Product Management:** Full CRUD (Create, Read, Update, Delete) with live image URL preview, category assignment, weight, pricing, and stock quantity controls.
- **Category Management:** Add, rename, and delete product categories via interactive modals.
- **Customer Directory:** View registered users, roles (`ROLE_ADMIN` / `ROLE_NORMAL`), emails, and delivery addresses.
- **Role-Based Access Control:** Separate Spring Security filter chains for customer routes (`/**`) and admin routes (`/admin/**`) with a custom `403` Access Denied page.

---

## Tech Stack

| Layer | Technology |
| :--- | :--- |
| **Backend** | Java 11+, Spring Boot 2.6.4, Spring MVC, Spring Security |
| **ORM & Persistence** | Hibernate 5 (`SessionFactory`), Spring Data JPA |
| **Database** | MySQL 8 |
| **Frontend** | JSP, JSTL, Bootstrap 5.3, Font Awesome 6, Custom CSS |
| **Build Tool** | Apache Maven |
| **Embedded Server** | Apache Tomcat (with `tomcat-embed-jasper`) |

---

## Project Structure

```text
e-commerce-internship/
├── basedata.sql                                  # Initial database schema & seed data
├── pom.xml                                       # Maven dependencies & build config
├── README.md
└── src/
    ├── main/
    │   ├── java/com/jtspringproject/JtSpringProject/
    │   │   ├── JtSpringProjectApplication.java   # Spring Boot entry point
    │   │   ├── HibernateConfiguration.java       # SessionFactory & TransactionManager
    │   │   ├── configuration/
    │   │   │   ├── PasswordConfiguration.java    # BCryptPasswordEncoder bean
    │   │   │   └── SecurityConfiguration.java    # Dual SecurityFilterChains (Admin & User)
    │   │   ├── controller/
    │   │   │   ├── AdminController.java          # Admin dashboard, products, categories, users
    │   │   │   ├── UserController.java           # Storefront, cart, checkout, profile, auth
    │   │   │   └── ErrorController.java          # Error handling
    │   │   ├── dao/
    │   │   │   ├── cartDao.java
    │   │   │   ├── cartProductDao.java
    │   │   │   ├── categoryDao.java
    │   │   │   ├── productDao.java
    │   │   │   └── userDao.java
    │   │   ├── models/
    │   │   │   ├── Cart.java
    │   │   │   ├── CartProduct.java
    │   │   │   ├── Category.java
    │   │   │   ├── Product.java
    │   │   │   └── User.java
    │   │   └── services/
    │   │       ├── cartService.java
    │   │       ├── categoryService.java
    │   │       ├── productService.java
    │   │       └── userService.java
    │   ├── resources/
    │   │   ├── application.properties            # Server, datasource & Hibernate config
    │   │   └── static/css/style.css              # Shared UI theme & component styles
    │   └── webapp/views/                         # JSP views (Storefront, Cart, Auth, Admin)
    └── test/
        └── java/com/jtspringproject/JtSpringProject/
            └── JtSpringProjectApplicationTests.java
```

---

## Installation & Setup

### Prerequisites
- **Java 11** or later (tested on Java 11 / 17 / 21)
- **MySQL 8.x** running locally (or accessible via network)
- **Maven 3.8+**

### Step-by-Step Guide

1. **Clone the Repository**
   ```sh
   git clone https://github.com/ravi20067/e-commerce-internship.git
   cd e-commerce-internship
   ```

2. **Initialize the MySQL Database**
   Run the provided SQL script to create the `ecommjava` database and seed sample categories, users, and products:
   ```sh
   mysql -u root -p < basedata.sql
   ```

3. **Configure Database Credentials**
   `src/main/resources/application.properties` supports environment variables with sensible defaults:
   ```properties
   db.url=${DB_URL:jdbc:mysql://localhost:3306/ecommjava?createDatabaseIfNotExist=true}
   db.username=${DB_USERNAME:root}
   db.password=${DB_PASSWORD:your_password}
   ```
   You can either export `DB_USERNAME` and `DB_PASSWORD` in your shell or update `application.properties` directly for local development:
   ```sh
   export DB_USERNAME=root
   export DB_PASSWORD=your_mysql_password
   ```

4. **Build & Run the Application**
   ```sh
   mvn clean spring-boot:run
   ```

5. **Access the Application**
   - **Customer Storefront:** `http://localhost:8080/`
   - **Customer Login:** `http://localhost:8080/login`
   - **Admin Portal:** `http://localhost:8080/admin/login`

---

## Default Seed Accounts (`basedata.sql`)

| Role | Username | Password | Notes |
| :--- | :--- | :--- | :--- |
| **Admin** | `admin` | `123456` | Accesses `/admin/Dashboard` |
| **Customer** | `lisa` | `123456` | Accesses storefront, cart & profile |

> **Note:** On startup, `JtSpringProjectApplication` automatically ensures the default `admin` and `lisa` accounts exist in the `CUSTOMER` table with valid BCrypt-hashed passwords. New registrations via `/register` are also stored in `CUSTOMER`.

---

## Endpoint Reference

### Customer & Public Routes
| Method | Endpoint | Description |
| :--- | :--- | :--- |
| `GET` | `/` | Storefront home with optional `?categoryId=` and `?search=` filters |
| `GET` | `/user/products` | Full tabular product catalog with search |
| `GET` | `/login` | Customer login page |
| `GET` | `/register` | Customer registration page |
| `POST` | `/newuserregister` | Register a new customer account (`ROLE_NORMAL`) |
| `GET` | `/cart` | View shopping cart and order summary |
| `POST` | `/cart/add` | Add a product to the cart |
| `POST` | `/cart/update` | Update quantity of a cart item |
| `GET` | `/cart/delete` | Remove an item from the cart |
| `POST` | `/cart/checkout` | Place order, deduct product stock, and clear cart |
| `GET` | `/profileDisplay` | View customer profile |
| `POST` | `/updateuser` | Update customer profile details |
| `GET` | `/logout` | Sign out customer session |

### Admin Routes (`/admin/**`)
| Method | Endpoint | Description |
| :--- | :--- | :--- |
| `GET` | `/admin/login` | Admin login page |
| `GET` | `/admin/` or `/admin/Dashboard` | Admin KPI dashboard |
| `GET` | `/admin/categories` | List all categories |
| `POST` | `/admin/categories` | Create a new category |
| `GET` | `/admin/categories/update` | Rename an existing category |
| `GET` | `/admin/categories/delete` | Delete a category |
| `GET` | `/admin/products` | List all products |
| `GET` | `/admin/products/add` | Show Add Product form |
| `POST` | `/admin/products/add` | Create a new product |
| `GET` | `/admin/products/update/{id}` | Show Update Product form |
| `POST` | `/admin/products/update/{id}` | Update an existing product |
| `GET` | `/admin/products/delete` | Delete a product |
| `GET` | `/admin/customers` | View registered users directory |

---

## Future Enhancements
- **Payment Gateway Integration:** Stripe / Razorpay checkout integration.
- **Order History & Tracking:** Persist completed orders in an `ORDERS` table for customer order history.
- **Product Reviews & Ratings:** Allow verified buyers to leave star ratings and feedback.
- **Image Upload Storage:** Support direct multipart file uploads to local/cloud storage alongside image URLs.
