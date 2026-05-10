<%@ Page Title="My Appointments" Language="C#" MasterPageFile="~/User Pages/User.Master" AutoEventWireup="true" CodeBehind="MyAppointments.aspx.cs" Inherits="HOMECARE.MyAppointments" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <style>
        .appointments-box {
            width: 700px;
            margin: 0 auto;
            text-align: center;
        }

        .appointments-box h2 {
            font-size: 38px;
            color: #1e5cc8;
            margin-bottom: 20px;
        }

        .appointment-tabs {
            display: flex;
            justify-content: center;
            margin-bottom: 25px;
        }

        .appointment-tabs span {
            background: #ddd;
            padding: 10px 38px;
            font-weight: bold;
            color: #333;
            display: inline-block;
        }

        .appointment-tabs .active-tab {
            background: white;
            border-bottom: 3px solid #1e5cc8;
        }

        .appointments-table {
            width: 100%;
            margin: 0 auto 30px auto;
            border-collapse: collapse;
            background: white;
            box-shadow: 0 3px 8px rgba(0,0,0,0.12);
            font-size: 14px;
        }

        .appointments-table th {
            background: #e5e7eb;
            color: #333;
            font-weight: bold;
            padding: 12px;
            border: 1px solid #d6d6d6;
            text-align: center;
        }

        .appointments-table td {
            padding: 13px;
            border: 1px solid #e0e0e0;
            text-align: center;
            color: #333;
        }

        .book-new-btn {
            margin-top: 10px;
            min-width: 230px;
        }
    </style>

    <section class="section">
        <div class="appointments-box">

            <h2>My Appointments :</h2>

            <div class="appointment-tabs">
                <span class="active-tab">Upcoming</span>
                <span>Past</span>
            </div>

            <asp:Label ID="lblMessage" runat="server"></asp:Label>

            <asp:GridView ID="gvAppointments" runat="server"
                AutoGenerateColumns="False"
                EmptyDataText="You do not have any appointments yet."
                CssClass="appointments-table"
                GridLines="None">

                <Columns>
                    <asp:BoundField DataField="ServiceName" HeaderText="Service Name" />
                    <asp:BoundField DataField="AppointmentDate" HeaderText="Date" />
                    <asp:BoundField DataField="AppointmentTime" HeaderText="Time" />
                </Columns>

            </asp:GridView>

            <asp:Button ID="btnBookNew" runat="server"
                Text="Book New Appointment"
                CssClass="btn book-new-btn"
                PostBackUrl="~/User Pages/Services.aspx" />

        </div>
    </section>

</asp:Content>