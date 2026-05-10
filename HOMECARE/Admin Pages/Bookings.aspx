<%@ Page Title="Manage Bookings" Language="C#" MasterPageFile="~/Admin Pages/Admin.Master" AutoEventWireup="true" CodeBehind="Bookings.aspx.cs" Inherits="HOMECARE.Admin_Pages.Bookings" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
    .page-title { font-size: 36px; font-weight: bold; color: #1a237e; padding: 30px 40px 10px; }
    .search-box { margin: 10px 40px 20px; display: flex; align-items: center; border: 1px solid #ccc; border-radius: 25px; padding: 8px 15px; width: 280px; background: white; }
    .search-box input { border: none; outline: none; font-size: 15px; width: 100%; }
    .table-container { margin: 0 40px; background: white; border-radius: 16px; padding: 20px; box-shadow: 0 4px 15px rgba(0,0,0,0.08); }
    table { width: 100%; border-collapse: collapse; }
    th { text-align: left; padding: 12px 15px; font-weight: bold; color: #1f2937; border-bottom: 2px solid #f0f0f0; }
    td { padding: 14px 15px; border-bottom: 1px solid #f0f0f0; color: #374151; }
    .booking-id { color: #1e5cc8; font-weight: bold; }
    .status { padding: 5px 12px; border-radius: 20px; font-size: 13px; font-weight: bold; }
    .confirmed { background: #d1fae5; color: #065f46; }
    .pending { background: #fef9c3; color: #854d0e; }
    .cancelled { background: #fee2e2; color: #991b1b; }
    .btn-edit { background: #eff6ff; color: #1e5cc8; border: 1px solid #bfdbfe; padding: 6px 14px; border-radius: 8px; cursor: pointer; }
    .btn-delete { background: #fff1f2; color: #e11d48; border: 1px solid #fecdd3; padding: 6px 14px; border-radius: 8px; cursor: pointer; margin-left: 5px; }
</style>

<div class="page-title">Manage Appointments</div>

<div class="search-box">
    <input type="text" placeholder="Search ..." id="searchInput" onkeyup="searchTable()" />
    <span>🔍</span>
</div>

<div class="table-container">
<asp:GridView ID="gvBookings" runat="server" AutoGenerateColumns="False" Width="100%" OnRowCommand="gvBookings_RowCommand">        <Columns>
           <asp:BoundField DataField="BookingID" HeaderText="Booking ID" ItemStyle-CssClass="booking-id" />
<asp:BoundField DataField="ClientName" HeaderText="Client Name" />
<asp:BoundField DataField="Service" HeaderText="Service" />
<asp:BoundField DataField="Date" HeaderText="Date" />
<asp:BoundField DataField="Time" HeaderText="Time" />
<asp:TemplateField HeaderText="Actions">
    <ItemTemplate>
        <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteBooking" CommandArgument='<%# Eval("BookingID") %>' CssClass="btn-delete" OnClientClick="return confirm('Are you sure?')">🗑 Delete</asp:LinkButton>
    </ItemTemplate>
</asp:TemplateField>
        </Columns>
    </asp:GridView>
</div>

<script>
    function searchTable() {
        var input = document.getElementById("searchInput").value.toLowerCase();
        var rows = document.querySelectorAll(".grid tr:not(:first-child)");
        rows.forEach(function (row) {
            row.style.display = row.innerText.toLowerCase().includes(input) ? "" : "none";
        });
    }
</script>

</asp:Content>