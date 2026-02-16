<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.shop.model.User" %>
<%@ page import="com.shop.model.Order" %>
<%@ page import="com.shop.model.CartItem" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Your Orders - AnandHub</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <%
        User user = (User) session.getAttribute("user");
        List<Order> orders = (List<Order>) request.getAttribute("orders");
        SimpleDateFormat dateFormat = new SimpleDateFormat("MMM dd, yyyy");
    %>
    
    <!-- Header -->
    <header class="main-header">
        <div class="header-container">
            <div class="header-left">
                <a href="products" class="logo">AnandHub</a>
            </div>
            
            <div class="header-right">
                <a href="products" class="header-item">
                    <span class="account-text">Continue Shopping</span>
                </a>
                <a href="cart" class="header-item">
                    <span class="account-text">Cart</span>
                </a>
                <a href="logout" class="header-item logout-btn">
                    <span class="account-text">Sign Out</span>
                </a>
            </div>
        </div>
    </header>
    
    <!-- Main Content -->
    <main class="main-content orders-page">
        <div class="orders-container">
            <h1 class="orders-title">Your Orders</h1>
            
            <% if (request.getAttribute("success") != null) { %>
                <div class="alert alert-success">
                    <%= request.getAttribute("success") %>
                </div>
            <% } %>
            
            <% if (orders == null || orders.isEmpty()) { %>
                <div class="empty-orders">
                    <svg width="80" height="80" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1">
                        <path d="M20 7h-9"></path>
                        <path d="M14 17H6a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h12a2 2 0 0 1 2 2v10"></path>
                        <circle cx="18" cy="18" r="3"></circle>
                        <path d="m20.2 20.2 1.8 1.8"></path>
                    </svg>
                    <h2>No orders yet</h2>
                    <p>Looks like you haven't placed any orders yet.</p>
                    <a href="products" class="btn btn-primary">Start Shopping</a>
                </div>
            <% } else { %>
                <div class="orders-list">
                    <% for (Order order : orders) { %>
                        <div class="order-card">
                            <div class="order-header">
                                <div class="order-header-section">
                                    <div class="order-info-item">
                                        <span class="label">Order Placed</span>
                                        <span class="value"><%= dateFormat.format(order.getOrderDate()) %></span>
                                    </div>
                                    <div class="order-info-item">
                                        <span class="label">Total</span>
                                        <span class="value">₹<%= String.format("%.2f", order.getTotalAmount()) %></span>
                                    </div>
                                    <div class="order-info-item">
                                        <span class="label">Ship To</span>
                                        <span class="value"><%= user.getFullName() %></span>
                                    </div>
                                </div>
                                <div class="order-header-section">
                                    <div class="order-info-item">
                                        <span class="label">Order # <%= order.getId() %></span>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="order-body">
                                <div class="order-status">
                                    <h3><%= order.getStatus() %></h3>
                                </div>
                                
                                <div class="order-items">
                                    <% for (CartItem item : order.getItems()) { %>
                                        <div class="order-item">
                                            <div class="order-item-image">
                                                <img src="<%= item.getProduct().getImageUrl() %>" alt="<%= item.getProduct().getName() %>">
                                            </div>
                                            <div class="order-item-details">
                                                <h4><%= item.getProduct().getName() %></h4>
                                                <p class="order-item-price">₹<%= String.format("%.2f", item.getProduct().getPrice()) %></p>
                                                <p class="order-item-qty">Quantity: <%= item.getQuantity() %></p>
                                            </div>
                                        </div>
                                    <% } %>
                                </div>
                            </div>
                        </div>
                    <% } %>
                </div>
            <% } %>
        </div>
    </main>
    
    <!-- Footer -->
    <footer class="main-footer">
        <div class="footer-bottom">
            <p>© 2026, AnandHub.com</p>
        </div>
    </footer>
</body>
</html>
