<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.shop.model.User" %>
<%@ page import="com.shop.model.CartItem" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Shopping Cart - AnandHub</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <%
        User user = (User) session.getAttribute("user");
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        double subtotal = 0;
        if (cart != null) {
            for (CartItem item : cart) {
                subtotal += item.getTotalPrice();
            }
        }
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
                <a href="logout" class="header-item logout-btn">
                    <span class="account-text">Sign Out</span>
                </a>
            </div>
        </div>
    </header>
    
    <!-- Main Content -->
    <main class="main-content cart-page">
        <div class="cart-container">
            <div class="cart-main">
                <h1 class="cart-title">Shopping Cart</h1>
                
                <% if (cart == null || cart.isEmpty()) { %>
                    <div class="empty-cart">
                        <svg width="80" height="80" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1">
                            <circle cx="9" cy="21" r="1"></circle>
                            <circle cx="20" cy="21" r="1"></circle>
                            <path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"></path>
                        </svg>
                        <h2>Your AnandHub Cart is empty</h2>
                        <p>Shop today's deals</p>
                        <a href="products" class="btn btn-primary">Continue Shopping</a>
                    </div>
                <% } else { %>
                    <div class="cart-items">
                        <% for (CartItem item : cart) { %>
                            <div class="cart-item">
                                <div class="item-image">
                                    <img src="<%= item.getProduct().getImageUrl() %>" alt="<%= item.getProduct().getName() %>">
                                </div>
                                <div class="item-details">
                                    <h3 class="item-name"><%= item.getProduct().getName() %></h3>
                                    <p class="item-description"><%= item.getProduct().getDescription() %></p>
                                    <div class="item-stock">In Stock</div>
                                    <div class="item-actions">
                                        <form action="cart" method="post" class="quantity-form">
                                            <input type="hidden" name="action" value="update">
                                            <input type="hidden" name="productId" value="<%= item.getProduct().getId() %>">
                                            <label for="qty-<%= item.getProduct().getId() %>">Qty:</label>
                                            <select name="quantity" id="qty-<%= item.getProduct().getId() %>" onchange="this.form.submit()">
                                                <% for (int i = 1; i <= 10; i++) { %>
                                                    <option value="<%= i %>" <%= i == item.getQuantity() ? "selected" : "" %>><%= i %></option>
                                                <% } %>
                                            </select>
                                        </form>
                                        
                                        <form action="cart" method="post" class="delete-form">
                                            <input type="hidden" name="action" value="remove">
                                            <input type="hidden" name="productId" value="<%= item.getProduct().getId() %>">
                                            <button type="submit" class="link-btn">Delete</button>
                                        </form>
                                    </div>
                                </div>
                                <div class="item-price">
                                    ₹<%= String.format("%.2f", item.getProduct().getPrice()) %>
                                </div>
                            </div>
                        <% } %>
                    </div>
                    
                    <div class="cart-subtotal-line">
                        <span>Subtotal (<%= cart.size() %> items):</span>
                        <span class="subtotal-amount">₹<%= String.format("%.2f", subtotal) %></span>
                    </div>
                <% } %>
            </div>
            
            <% if (cart != null && !cart.isEmpty()) { %>
                <div class="cart-sidebar">
                    <div class="checkout-box">
                        <div class="subtotal-line">
                            <span>Subtotal (<%= cart.size() %> items):</span>
                            <span class="amount">₹<%= String.format("%.2f", subtotal) %></span>
                        </div>
                        
                        <form action="orders" method="post">
                            <button type="submit" class="btn btn-checkout">Proceed to Checkout</button>
                        </form>
                    </div>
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
