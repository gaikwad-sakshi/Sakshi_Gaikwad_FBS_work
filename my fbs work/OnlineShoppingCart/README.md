# 🛒 Online Shopping Cart System

A Java-based web application that provides an online shopping platform where users can browse products, manage their cart, place orders, make payments, and maintain a wishlist.

The application also includes an **Admin Module** for managing products, users, and orders.

---

## 📌 Project Overview

The **Online Shopping Cart System** is developed using Java web technologies and follows a layered architecture.

Users can:

- Register and log in
- Browse available products
- View product details
- Add products to the shopping cart
- Update cart quantities
- Remove products from the cart
- Buy products
- Checkout and place orders
- Make payments
- View and manage orders
- Add products to a wishlist
- Set price alerts
- Receive stock notifications
- Manage their shopping budget
- View browsing history

Administrators can:

- Log in to the Admin Panel
- Manage products
- Add, update, and delete products
- View registered users
- Manage users
- View customer orders
- Update order status

---

## ✨ Features

### 👤 Customer Module

- User Registration
- User Login and Logout
- Product Browsing
- Product Details
- Category-based Product Filtering
- Shopping Cart
- Update Cart Quantity
- Remove Cart Items
- Buy Now
- Checkout
- Payment
- Order Placement
- View Orders
- Cancel Orders
- Wishlist
- Price Alerts
- Stock Notifications
- User Budget
- Browsing History
- Product Recommendations

### 👨‍💼 Admin Module

- Admin Login
- Admin Dashboard
- Add Product
- Update Product
- Delete Product
- View Products
- View Customers
- Delete Customers
- View Orders
- Update Order Status
- Manage Product Stock

---

# 🛠️ Technologies Used

| Technology | Usage |
|---|---|
| Java 21 | Backend development |
| JSP | Dynamic web pages |
| Jakarta Servlets | Request and response handling |
| JDBC | Database connectivity |
| MySQL | Database |
| HTML | Page structure |
| CSS | Styling |
| JavaScript | Client-side functionality |
| Apache Tomcat 10.1 | Application server |
| Eclipse IDE | Development |
| MySQL Connector/J 8.0.33 | MySQL JDBC Driver |

---

# 🏗️ Project Architecture

The project follows a layered architecture:

```text
User
  │
  ▼
JSP / Web Pages
  │
  ▼
Servlet Layer
  │
  ▼
Service Layer
  │
  ▼
DAO Layer
  │
  ▼
JDBC
  │
  ▼
MySQL Database
