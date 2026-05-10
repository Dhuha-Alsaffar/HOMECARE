<%@ Page Title="Add Service" Language="C#" MasterPageFile="~/Admin Pages/Admin.Master" AutoEventWireup="true" CodeBehind="AddService.aspx.cs" Inherits="HOMECARE.Admin_Pages.AddService" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
    .page-title { font-size: 36px; font-weight: bold; color: #1a237e; padding: 30px 40px 10px; }
    .form-box { background: white; border-radius: 16px; padding: 30px; box-shadow: 0 4px 15px rgba(0,0,0,0.08); margin: 20px 40px; max-width: 500px; }
    .label { font-weight: bold; color: #374151; display: block; margin-bottom: 6px; margin-top: 15px; }
    .input { width: 100%; box-sizing: border-box; padding: 12px; border: 1px solid #d1d5db; border-radius: 9px; font-size: 14px; }
    .input:focus { outline: none; border-color: #1e5cc8; }
    textarea.input { height: 90px; resize: vertical; }
    .row { display: flex; gap: 15px; }
    .row .input { width: 100%; }
    .availability-box { background: #f0f4ff; border-radius: 12px; padding: 20px; margin-top: 20px; }
    .availability-box h4 { color: #1a237e; font-size: 13px; letter-spacing: 1px; margin-bottom: 15px; }
    select.input { background: white; }
    .btn-add { background: #1e5cc8; color: white; border: none; padding: 12px 25px; border-radius: 8px; font-size: 15px; font-weight: bold; cursor: pointer; margin-top: 20px; }
    .btn-add:hover { background: #174ca8; }
    .btn-cancel { background: white; color: #374151; border: 1px solid #d1d5db; padding: 12px 25px; border-radius: 8px; font-size: 15px; cursor: pointer; margin-top: 20px; margin-left: 10px; }
    .msg { margin-top: 10px; font-size: 14px; }
    .msg-success { color: green; }
    .msg-error { color: red; }
</style>

<div class="page-title">Add Services</div>

<div class="form-box">
    <label class="label">Service Name</label>
    <asp:TextBox ID="txtName" runat="server" CssClass="input" placeholder="e.g. House Cleaning" />

    <label class="label">Description</label>
    <asp:TextBox ID="txtDesc" runat="server" CssClass="input" TextMode="MultiLine" placeholder="Describe what this service includes..." />

    <div class="row">
        <div>
            <label class="label">Price (SAR)</label>
            <asp:TextBox ID="txtPrice" runat="server" CssClass="input" placeholder="e.g. 100" />
        </div>
        <div>
            <label class="label">Duration</label>
            <asp:TextBox ID="txtDuration" runat="server" CssClass="input" placeholder="e.g. 2 hours" />
        </div>
    </div>

    <div class="availability-box">
        <h4>AVAILABILITY SETTINGS</h4>
        <label class="label">Status</label>
        <asp:DropDownList ID="ddlStatus" runat="server" CssClass="input">
            <asp:ListItem Value="">Select status</asp:ListItem>
            <asp:ListItem Value="Available">Available</asp:ListItem>
            <asp:ListItem Value="Unavailable">Unavailable</asp:ListItem>
        </asp:DropDownList>

        <div class="row" style="margin-top:15px;">
            <div>
                <label class="label">Available From</label>
                <asp:TextBox ID="txtFrom" runat="server" CssClass="input" TextMode="Date" />
            </div>
            <div>
                <label class="label">Available Until</label>
                <asp:TextBox ID="txtUntil" runat="server" CssClass="input" TextMode="Date" />
            </div>
        </div>

        <div class="row" style="margin-top:15px;">
            <div>
                <label class="label">Time From</label>
                <asp:TextBox ID="txtTimeFrom" runat="server" CssClass="input" TextMode="Time" />
            </div>
            <div>
                <label class="label">Time To</label>
                <asp:TextBox ID="txtTimeTo" runat="server" CssClass="input" TextMode="Time" />
            </div>
        </div>
    </div>

    <asp:Button ID="btnAdd" runat="server" Text="Add Service" CssClass="btn-add" OnClick="btnAdd_Click" />
    <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn-cancel" OnClick="btnCancel_Click" CausesValidation="false" />

    <asp:Label ID="lblMsg" runat="server" CssClass="msg" />
</div>

</asp:Content>