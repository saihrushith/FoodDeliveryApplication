<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="com.food.model.OrderTable" %>
<%@ page import="com.food.model.User" %>
<%@ page import="com.food.model.AdminUser" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%
    AdminUser admin = (AdminUser) session.getAttribute("loggedInAdmin");
    if (admin == null) {
        response.sendRedirect("admin_login.html");
        return;
    }
    List<OrderTable> orders = (List<OrderTable>) request.getAttribute("orders");
    Map<Integer, User> orderUsers = (Map<Integer, User>) request.getAttribute("orderUsers");
    Integer restaurantId = (Integer) request.getAttribute("restaurantId");
    SimpleDateFormat sdf = new SimpleDateFormat("MMM dd, yyyy - hh:mm a");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Orders - CraveCart Admin</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        .dashboard-container {
            max-width: 1200px;
            margin: 40px auto;
            padding: 0 20px;
        }
        .dashboard-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 1px solid var(--border-color);
        }
        .order-card {
            background: white;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
            border: 1px solid var(--border-color);
            margin-bottom: 20px;
            overflow: hidden;
            display: flex;
            flex-direction: column;
        }
        .order-header {
            display: flex;
            justify-content: space-between;
            background: #fafafa;
            padding: 15px 20px;
            border-bottom: 1px solid var(--border-color);
        }
        .order-body {
            display: flex;
            padding: 20px;
            gap: 30px;
        }
        .order-info, .customer-info {
            flex: 1;
        }
        .order-actions {
            padding: 15px 20px;
            background: #fafafa;
            border-top: 1px solid var(--border-color);
            display: flex;
            gap: 10px;
            justify-content: flex-end;
        }
        .info-label {
            font-size: 13px;
            color: var(--text-muted);
            margin-bottom: 3px;
        }
        .info-value {
            font-size: 15px;
            font-weight: 600;
            color: var(--text-dark);
            margin-bottom: 15px;
        }
        .status-badge {
            display: inline-block;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: 700;
        }
        .status-Pending { background: #fff3cd; color: #856404; }
        .status-Preparing { background: #cce5ff; color: #004085; }
        .status-OutForDelivery { background: #d4edda; color: #155724; }
        .status-Delivered { background: #e2e3e5; color: #383d41; }
        .status-Cancelled { background: #f8d7da; color: #721c24; }
        
        .btn {
            padding: 10px 20px;
            border: none;
            border-radius: 6px;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            font-size: 14px;
            transition: opacity 0.2s;
        }
        .btn:hover { opacity: 0.9; }
        .btn-accept { background: #28a745; color: white; }
        .btn-out { background: #17a2b8; color: white; }
        .btn-deliver { background: #6c757d; color: white; }
        .btn-reject { background: #dc3545; color: white; }
        .empty-state { text-align: center; padding: 60px; background: white; border-radius: 12px; }
    </style>
</head>
<body style="background-color: #f8f9fa; font-family: var(--font-family); margin: 0;">

    <header class="navbar" style="box-shadow: 0 2px 8px rgba(0,0,0,0.05); background: white;">
        <div class="nav-container">
            <div class="logo">CraveCart <span>Admin</span></div>
            <div class="auth-links">
                <a href="admin_dashboard" style="font-weight: 500; color: #555; text-decoration: none; margin-right: 15px;">Dashboard</a>
                <a href="LogoutServlet" style="color: var(--brand-color); font-weight: 600; text-decoration: none;">Logout</a>
            </div>
        </div>
    </header>

    <div class="dashboard-container">
        <div class="dashboard-header">
            <h1>Manage Orders</h1>
            <a href="admin_dashboard" class="btn" style="background: #e0e0e0; color: #333;">Back to Dashboard</a>
        </div>

        <% if (orders == null || orders.isEmpty()) { %>
            <div class="empty-state">
                <h3>No Orders Yet</h3>
                <p style="color: var(--text-muted);">This restaurant hasn't received any orders yet.</p>
            </div>
        <% } else { %>
            <% for (OrderTable order : orders) { 
                User customer = orderUsers.get(order.getOrderId());
            %>
                <div class="order-card">
                    <div class="order-header">
                        <div>
                            <strong>Order #<%= order.getOrderId() %></strong>
                            <span style="color: #666; margin-left: 15px; font-size: 14px;"><%= sdf.format(order.getOrderDate()) %></span>
                        </div>
                        <div>
                            <span class="status-badge status-<%= order.getStatus() %>"><%= order.getStatus() %></span>
                        </div>
                    </div>
                    
                    <div class="order-body">
                        <div class="order-info">
                            <div class="info-label">Total Amount</div>
                            <div class="info-value">₹<%= String.format("%.2f", order.getTotalAmount()) %></div>
                            
                            <div class="info-label">Payment Method</div>
                            <div class="info-value"><%= order.getPaymentMethod() %></div>
                        </div>
                        
                        <div class="customer-info">
                            <div class="info-label">Customer Name</div>
                            <div class="info-value"><%= customer != null ? customer.getUsername() : "Unknown" %></div>
                            
                            <div class="info-label">Delivery Address</div>
                            <div class="info-value" style="font-weight: 400; line-height: 1.4;"><%= customer != null && customer.getAddress() != null ? customer.getAddress() : "No address provided" %></div>
                        </div>
                    </div>
                    
                    <div class="order-actions">
                        <% if ("Pending".equals(order.getStatus())) { %>
                            <form action="update_order_status" method="POST" style="display:inline;">
                                <input type="hidden" name="orderId" value="<%= order.getOrderId() %>">
                                <input type="hidden" name="restaurantId" value="<%= restaurantId %>">
                                <input type="hidden" name="status" value="Cancelled">
                                <button type="submit" class="btn btn-reject">Reject Order</button>
                            </form>
                            <form action="update_order_status" method="POST" style="display:inline;">
                                <input type="hidden" name="orderId" value="<%= order.getOrderId() %>">
                                <input type="hidden" name="restaurantId" value="<%= restaurantId %>">
                                <input type="hidden" name="status" value="Preparing">
                                <button type="submit" class="btn btn-accept">Accept & Prepare</button>
                            </form>
                        <% } else if ("Preparing".equals(order.getStatus())) { %>
                            <form action="update_order_status" method="POST" style="display:inline;">
                                <input type="hidden" name="orderId" value="<%= order.getOrderId() %>">
                                <input type="hidden" name="restaurantId" value="<%= restaurantId %>">
                                <input type="hidden" name="status" value="OutForDelivery">
                                <button type="submit" class="btn btn-out">Out for Delivery</button>
                            </form>
                        <% } else if ("OutForDelivery".equals(order.getStatus())) { %>
                            <form action="update_order_status" method="POST" style="display:inline;">
                                <input type="hidden" name="orderId" value="<%= order.getOrderId() %>">
                                <input type="hidden" name="restaurantId" value="<%= restaurantId %>">
                                <input type="hidden" name="status" value="Delivered">
                                <button type="submit" class="btn btn-deliver">Mark as Delivered</button>
                            </form>
                        <% } else { %>
                            <span style="color: var(--text-muted); font-size: 14px; font-weight: 600; padding: 10px;">Order <%= order.getStatus() %></span>
                        <% } %>
                    </div>
                </div>
            <% } %>
        <% } %>
    </div>
</body>
</html>
