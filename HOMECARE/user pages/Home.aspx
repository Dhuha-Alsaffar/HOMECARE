<%@ Page Title="Home" Language="C#" MasterPageFile="~/User Pages/User.Master" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="HOMECARE.Home" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="hero">
        <div class="hero-box">
            <h1>Home Services Made Easy</h1>
            <p>
                Book trusted home care services such as electrical maintenance, plumbing,
                cleaning, and pest control with a simple and fast appointment system.
            </p>
            <asp:Button ID="btnBookNow" runat="server" Text="Book Now" CssClass="main-btn" OnClick="btnBookNow_Click" />
        </div>
    </section>

    <section class="section">
        <h2>Why Choose HomeCare?</h2>
        <p class="subtitle">A smart way to manage your home service appointments</p>

        <div class="cards">
            <div class="feature-card">
                <h3>Easy Booking</h3>
                <p>Select the service, date, and time in just a few clicks.</p>
            </div>

            <div class="feature-card">
                <h3>Trusted Services</h3>
                <p>Reliable services designed to meet your daily home needs.</p>
            </div>

            <div class="feature-card">
                <h3>Appointment Tracking</h3>
                <p>View and manage your upcoming and previous appointments easily.</p>
            </div>
        </div>
    </section>

    <section class="section">
        <h2>Our Services</h2>
        <p class="subtitle">All your home needs in one place</p>

        <div class="cards">
            <div class="service-card">
                <img src="../Images/electrical.jpg" />
                <h3>Electrical Maintenance</h3>
                <p>Repair lights, wiring, outlets, and electrical issues safely.</p>
            </div>

            <div class="service-card">
                <img src="../Images/plumbing.jpg" />
                <h3>Plumbing</h3>
                <p>Fix water leaks, pipes, sinks, and plumbing problems.</p>
            </div>

            <div class="service-card">
                <img src="../Images/cleaning.jpg" />
                <h3>House Cleaning</h3>
                <p>Professional cleaning services for a fresh and comfortable home.</p>
            </div>

            <div class="service-card">
                <img src="../Images/pest.jpg" />
                <h3>Pest Control</h3>
                <p>Safe pest control service for insects and home protection.</p>
            </div>
        </div>
    </section>

</asp:Content>