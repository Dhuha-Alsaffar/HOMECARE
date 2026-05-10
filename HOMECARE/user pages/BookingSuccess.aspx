<%@ Page Title="" Language="C#" MasterPageFile="~/user pages/User.Master" AutoEventWireup="true" CodeBehind="BookingSuccess.aspx.cs" Inherits="HOMECARE.user_pages.BookingSuccess" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    
    <style>
        .services-wrapper {
            text-align: center;
            padding: 40px 20px;
            font-family: Arial, sans-serif;
        }
        .main-title {
            color: #274472;
            font-size: 2.5em;
            margin-bottom: 10px;
            font-weight: bold;
        }
        .sub-title {
            color: #555;
            margin-bottom: 40px;
            line-height: 1.5;
        }
        .cards-container {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 25px;
        }
        .service-card {
            background: #ffffff;
            border: 1px solid #e0e0e0;
            border-radius: 12px;
            padding: 25px 20px;
            width: 260px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.05);
            display: flex;
            flex-direction: column;
            align-items: center;
            text-align: center;
        }
        .icon-box i {
            font-size: 2.5em;
            color: #274472;
            margin-bottom: 15px;
        }
        .service-card h3 {
            font-size: 1.2em;
            margin-bottom: 10px;
            color: #333;
            font-weight: bold;
        }
        .service-card p {
            font-size: 0.9em;
            color: #666;
            margin-bottom: 20px;
            line-height: 1.5;
            flex-grow: 1;
        }
        .book-btn {
            background-color: #274472;
            color: white;
            border: none;
            border-radius: 8px;
            padding: 10px 30px;
            font-size: 1em;
            font-weight: bold;
            cursor: pointer;
            width: 80%;
            margin-top: auto;
            transition: background-color 0.3s;
        }
        .book-btn:hover {
            background-color: #1c3358;
        }
    </style>

    <div class="services-wrapper">
        <h1 class="main-title">All Your Home Needs in <br /> One Place</h1>
        <p class="sub-title">Choose from our wide range of reliable home maintenance <br /> and cleaning services.</p>

        <div class="cards-container">
            <div class="service-card">
                <div class="icon-box"><i class="fas fa-bolt"></i></div>
                <h3>Electrical Maintenance</h3>
                <p>Safe and professional electrical repairs, wiring, and lighting installation.</p>
                <asp:Button ID="btnElect" runat="server" Text="BookNow" CssClass="book-btn" PostBackUrl="BookAppointment.aspx" OnClick="btnElect_Click" />
            </div>

            <div class="service-card">
                <div class="icon-box"><i class="fas fa-tint"></i></div>
                <h3>Plumbing Services</h3>
                <p>Expert solutions for leaks, pipe repairs, and water system maintenance.</p>
                <asp:Button ID="btnPlumb" runat="server" Text="BookNow" CssClass="book-btn" PostBackUrl="BookAppointment.aspx" />
            </div>

            <div class="service-card">
                <div class="icon-box"><i class="fas fa-home"></i></div>
                <h3>Home Cleaning</h3>
                <p>Deep cleaning and sanitization services for a healthier home environment.</p>
                <asp:Button ID="btnClean" runat="server" Text="BookNow" CssClass="book-btn" PostBackUrl="BookAppointment.aspx" />
            </div>

            <div class="service-card">
                <div class="icon-box"><i class="fas fa-bug"></i></div>
                <h3>Pest Control</h3>
                <p>Effective and safe treatments to keep your home free from all types of pests.</p>
                <asp:Button ID="btnPest" runat="server" Text="BookNow" CssClass="book-btn" PostBackUrl="BookAppointment.aspx" />
            </div>
        </div>
    </div>
</asp:Content>