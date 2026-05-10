<%@ Page Title="Admin Home" Language="C#" MasterPageFile="~/Admin Pages/Admin.Master" AutoEventWireup="true" CodeBehind="AdminHome.aspx.cs" Inherits="HOMECARE.AdminHome" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
    .hero-admin { background: #e8eef8; padding: 80px 30px; text-align: center; }
    .hero-admin h1 { font-size: 42px; color: #1a237e; font-weight: bold; margin-bottom: 15px; }
    .hero-admin p { font-size: 18px; color: #4b5563; line-height: 1.7; max-width: 700px; margin: 0 auto 25px; }
    .hero-btn { background: #1e5cc8; color: white; border: none; padding: 14px 30px; border-radius: 9px; font-size: 16px; font-weight: bold; cursor: pointer; }
    .hero-btn:hover { background: #174ca8; }
    .section { padding: 55px 35px; text-align: center; background: #f4f7fb; }
    .section h2 { color: #1a237e; font-size: 32px; margin-bottom: 8px; }
    .subtitle { color: #6b7280; margin-bottom: 30px; }
    .cards { display: flex; justify-content: center; gap: 25px; flex-wrap: wrap; }
    .card { background: white; width: 260px; border-radius: 18px; box-shadow: 0 5px 18px rgba(0,0,0,0.10); padding: 30px 20px; transition: transform 0.2s; text-align: center; }
    .card:hover { transform: translateY(-5px); }
    .card h3 { color: #1e5cc8; margin-bottom: 10px; font-size: 20px; }
    .card p { color: #555; font-size: 14px; line-height: 1.5; margin-bottom: 20px; }
    .card-btn { background: #1e5cc8; color: white; border: none; padding: 10px 22px; border-radius: 8px; font-weight: bold; cursor: pointer; }
    .card-btn:hover { background: #174ca8; }
</style>


<div class="hero-admin">
    <h1>Admin Control Center</h1>
    <p>Welcome to the HomeCare admin area. From here, you can manage users, services, appointments, and monitor system activity.</p>
    <asp:Button ID="btnDashboard" runat="server" Text="Go to Dashboard" CssClass="hero-btn" OnClick="btnDashboard_Click" />
</div>

<div class="section">
    <h2>Admin Tools</h2>
    <p class="subtitle">Manage and control the HomeCare system</p>
    <div class="cards">
        <div class="card">
            <h3>👥 Manage Users</h3>
            <p>View, add, edit, and delete registered users in the system.</p>
            <asp:Button ID="btnUsers" runat="server" Text="Manage Users" CssClass="card-btn" OnClick="btnUsers_Click" />
        </div>
        <div class="card">
            <h3>🛠 Manage Services</h3>
            <p>Add services, update prices, duration, and service information.</p>
            <asp:Button ID="btnServices" runat="server" Text="Manage Services" CssClass="card-btn" OnClick="btnServices_Click" />
        </div>
        <div class="card">
            <h3>📅 Manage Bookings</h3>
            <p>Track client bookings and manage appointment records.</p>
            <asp:Button ID="btnBookings" runat="server" Text="Manage Bookings" CssClass="card-btn" OnClick="btnBookings_Click" />
        </div>
    </div>
</div>

</asp:Content>