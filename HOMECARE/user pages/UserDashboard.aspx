<%@ Page Title="User Dashboard" Language="C#" MasterPageFile="~/User Pages/User.Master" AutoEventWireup="true" CodeBehind="UserDashboard.aspx.cs" Inherits="HOMECARE.UserDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="dashboard">
        <h2>User Dashboard</h2>

        <p style="font-size:18px;">
            Welcome, <strong><%= Session["Name"] %></strong>
        </p>

        <p>From here, you can browse services, book appointments, and manage your profile.</p>

        <div class="dashboard-cards">

    <a href="Services.aspx" class="dashboard-card">
        <img src="../Images/dashboard/FindAppointment.jpeg" alt="Find Appointment" />
        <h3>Find Appointment</h3>
        <p>Browse available home care services and book a suitable appointment.</p>
    </a>

    <a href="MyAppointments.aspx" class="dashboard-card">
        <img src="../Images/dashboard/MyAppointments.jpg" alt="My Appointments" />
        <h3>My Appointments</h3>
        <p>View the appointments you have already booked.</p>
    </a>

</div>
    </div>
</asp:Content>