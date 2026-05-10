<%@ Page Title="Admin Dashboard" Language="C#" MasterPageFile="~/Admin Pages/Admin.Master" AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs" Inherits="HOMECARE.AdminDashboard" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
    .hero-admin {
        background: #e8eef8;
        padding: 70px 30px;
        text-align: center;
    }
    .hero-admin h1 {
        font-size: 42px;
        color: #1a237e;
        font-weight: bold;
    }
    .hero-admin p {
        color: #555;
        margin-top: 12px;
        font-size: 16px;
    }
    .stats {
        display: flex;
        justify-content: center;
        gap: 30px;
        padding: 40px 30px;
        flex-wrap: wrap;
    }
    .stat-card {
        background: white;
        border-radius: 16px;
        padding: 20px 40px;
        box-shadow: 0 4px 15px rgba(0,0,0,0.08);
        display: flex;
        align-items: center;
        gap: 15px;
        min-width: 180px;
    }
    .stat-card .icon { font-size: 30px; color: #555; }
    .stat-card .info .label { color: #888; font-size: 13px; }
    .stat-card .info .value { font-size: 32px; font-weight: bold; color: #1a237e; }
    .charts-section {
        background: #f0f2f8;
        padding: 30px;
        display: flex;
        justify-content: center;
        gap: 30px;
        flex-wrap: wrap;
    }
    .chart-box {
        background: white;
        border-radius: 16px;
        padding: 20px;
        box-shadow: 0 4px 15px rgba(0,0,0,0.08);
    }
    footer {
        background: #e5e7eb;
        padding: 18px;
        text-align: center;
        color: #4b5563;
        font-size: 13px;
        margin-top: 0;
    }
</style>

<!-- Hero -->
<div class="hero-admin">
    <h1>Admin Dashboard</h1>
    <p>Manage users, services, and bookings with ease.</p>
</div>

<!-- Stats -->
<div class="stats">
    <div class="stat-card">
        <div class="icon">👤</div>
        <div class="info">
            <div class="label">Total Users</div>
            <div class="value"><asp:Label ID="lblUsers" runat="server" Text="320" /></div>
        </div>
    </div>
    <div class="stat-card">
        <div class="icon">🕐</div>
        <div class="info">
            <div class="label">New Appointments</div>
            <div class="value"><asp:Label ID="lblAppointments" runat="server" Text="17" /></div>
        </div>
    </div>
    <div class="stat-card">
        <div class="icon">🛒</div>
        <div class="info">
            <div class="label">Active Services</div>
            <div class="value"><asp:Label ID="lblServices" runat="server" Text="5" /></div>
        </div>
    </div>
</div>

<!-- Charts -->
<div class="charts-section">
    <div class="chart-box">
        <canvas id="lineChart" width="400" height="250"></canvas>
    </div>
    <div class="chart-box">
        <canvas id="pieChart" width="300" height="250"></canvas>
    </div>
</div>

<footer>
    © 2026 HomeCare Appointment System<br />All Rights Reserved.
</footer>

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script>
    new Chart(document.getElementById('lineChart'), {
        type: 'line',
        data: {
            labels: ['JAN', 'FEB', 'MAR', 'APR', 'MAY', 'JUN', 'JUL', 'AUG', 'SEP', 'OCT', 'NOV', 'DEC'],
            datasets: [{
                data: [60, 75, 95, 40, 80, 60, 70, 30, 65, 55, 70, 85],
                borderColor: '#7986cb',
                backgroundColor: 'rgba(121,134,203,0.1)',
                fill: true,
                tension: 0.4,
                pointBackgroundColor: 'white',
                pointBorderColor: '#7986cb',
                pointRadius: 5
            }]
        },
        options: { plugins: { legend: { display: false } }, scales: { y: { beginAtZero: true } } }
    });

    new Chart(document.getElementById('pieChart'), {
        type: 'pie',
        data: {
            labels: ['Plumbing', 'House Cleaning', 'Electrical Maintenance', 'Sanitization'],
            datasets: [{
                data: [40, 30, 20, 10],
                backgroundColor: ['#7986cb', '#64b5f6', '#81c784', '#e57373']
            }]
        },
        options: {
            plugins: {
                title: { display: true, text: 'Popular Services', font: { size: 14 } },
                legend: { position: 'right' }
            }
        }
    });
</script>

</asp:Content>