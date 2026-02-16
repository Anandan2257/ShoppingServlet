<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.shop.model.User" %>
<%@ page import="com.shop.model.Product" %>
<%@ page import="com.shop.model.CartItem" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Products - AnandHub</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <%
        User user = (User) session.getAttribute("user");
        List<Product> products = (List<Product>) request.getAttribute("products");
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        int cartCount = (cart != null) ? cart.size() : 0;
    %>
    
    <!-- Header -->
    <header class="main-header">
        <div class="header-container">
            <div class="header-left">
                <a href="products" class="logo">AnandHub</a>
                
                <div class="deliver-to">
                    <span class="small-text">Deliver to</span>
                    <span class="location"><%= user.getFullName() %></span>
                </div>
            </div>
            
            <div class="header-center">
                <form action="products" method="get" class="search-form">
                    <select name="category" class="search-select">
                        <option value="">All</option>
                        <option value="Electronics">Electronics</option>
                        <option value="Clothing">Clothing</option>
                        <option value="Books">Books</option>
                        <option value="Home">Home & Kitchen</option>
                        <option value="Sports">Sports</option>
                    </select>
                    <input type="text" name="search" class="search-input" placeholder="Search products...">
                    <button type="submit" class="search-btn">
                        <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor">
                            <circle cx="11" cy="11" r="8"></circle>
                            <path d="m21 21-4.35-4.35"></path>
                        </svg>
                    </button>
                </form>
            </div>
            
            <div class="header-right">
                <div class="header-item">
                    <span class="small-text">Hello, <%= user.getUsername() %></span>
                    <span class="account-text">Account & Lists</span>
                </div>
                
                <a href="orders" class="header-item">
                    <span class="small-text">Returns</span>
                    <span class="account-text">& Orders</span>
                </a>
                
                <a href="cart" class="cart-btn">
                    <svg width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor">
                        <circle cx="9" cy="21" r="1"></circle>
                        <circle cx="20" cy="21" r="1"></circle>
                        <path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"></path>
                    </svg>
                    <span class="cart-count"><%= cartCount %></span>
                    <span class="cart-text">Cart</span>
                </a>
                
                <a href="logout" class="header-item logout-btn">
                    <span class="account-text">Sign Out</span>
                </a>
            </div>
        </div>
    </header>
    
    <!-- Navigation -->
    <nav class="nav-bar">
        <div class="nav-container">
            <a href="products" class="nav-link active">All Products</a>
            <a href="products?category=Electronics" class="nav-link">Electronics</a>
            <a href="products?category=Clothing" class="nav-link">Fashion</a>
            <a href="products?category=Books" class="nav-link">Books</a>
            <a href="products?category=Home" class="nav-link">Home & Kitchen</a>
            <a href="products?category=Sports" class="nav-link">Sports & Outdoors</a>
        </div>
    </nav>
    
    <!-- Main Content -->
    <main class="main-content">
        <div class="products-container">
            <h2 class="section-title">Products</h2>
            
            <% if (products == null || products.isEmpty()) { %>
                <div class="empty-state">
                    <p>No products found</p>
                </div>
            <% } else { %>
                <div class="products-grid">
                    <% for (Product product : products) { %>
                        <div class="product-card">
                            <div class="product-image">
                                <img src="<%= product.getImageUrl() %>" alt="<%= product.getName() %>">
                            </div>
                            <div class="product-info">
                                <h3 class="product-name"><%= product.getName() %></h3>
                                <div class="product-rating">
                                    <% for (int i = 0; i < 5; i++) { %>
                                        <span class="star <%= i < product.getRating() ? "filled" : "" %>">★</span>
                                    <% } %>
                                    <span class="rating-count">(<%= product.getRating() %>)</span>
                                </div>
                                <div class="product-price">₹<%= String.format("%.2f", product.getPrice()) %></div>
                                <p class="product-description"><%= product.getDescription() %></p>
                                
                                <% if (product.getStock() > 0) { %>
                                    <form action="cart" method="post" class="add-cart-form">
                                        <input type="hidden" name="action" value="add">
                                        <input type="hidden" name="productId" value="<%= product.getId() %>">
                                        <input type="hidden" name="quantity" value="1">
                                        <button type="submit" class="btn btn-cart">Add to Cart</button>
                                    </form>
                                <% } else { %>
                                    <button class="btn btn-disabled" disabled>Out of Stock</button>
                                <% } %>
                            </div>
                        </div>
                    <% } %>
                </div>
            <% } %>
        </div>
    </main>
    
    
    <!-- Footer -->
    <footer class="main-footer">
        <div class="footer-top">
            <a href="#" class="back-to-top">Back to top</a>
        </div>
        <div class="footer-content">
            <div class="footer-column">
                <h4>Get to Know Us</h4>
                <ul>
                    <li><a href="#">About Us</a></li>
                    <li><a href="#">Careers</a></li>
                    <li><a href="#">Press Releases</a></li>
                </ul>
            </div>
            <div class="footer-column">
                <h4>Make Money with Us</h4>
                <ul>
                    <li><a href="#">Sell on AnandHub</a></li>
                    <li><a href="#">Become an Affiliate</a></li>
                    <li><a href="#">Advertise Your Products</a></li>
                </ul>
            </div>
            <div class="footer-column">
                <h4>Let Us Help You</h4>
                <ul>
                    <li><a href="#">Your Account</a></li>
                    <li><a href="#">Your Orders</a></li>
                    <li><a href="#">Shipping Rates & Policies</a></li>
                    <li><a href="#">Returns & Replacements</a></li>
                </ul>
            </div>
        </div>
        <div class="footer-bottom">
            <p>© 2026, AnandHub.com</p>
        </div>
    </footer>
</body>
</html>
