<%@ Page Title="Add User" Language="C#" MasterPageFile="~/Admin Pages/Admin.Master" AutoEventWireup="true" CodeBehind="AddUser.aspx.cs" Inherits="HOMECARE.Admin_Pages.AddUser" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
    .page-title { font-size: 36px; font-weight: bold; color: #1a237e; padding: 30px 40px 10px; }
    .form-box { background: white; border-radius: 16px; padding: 35px; box-shadow: 0 4px 15px rgba(0,0,0,0.08); margin: 20px auto; max-width: 450px; }
    .label { font-weight: bold; color: #374151; display: block; margin-bottom: 6px; margin-top: 15px; }
    .input { width: 100%; box-sizing: border-box; padding: 12px; border: 1px solid #d1d5db; border-radius: 9px; font-size: 14px; }
    .input:focus { outline: none; border-color: #1e5cc8; }
    .btn-add { background: #1e5cc8; color: white; border: none; padding: 12px 25px; border-radius: 8px; font-size: 15px; font-weight: bold; cursor: pointer; margin-top: 20px; }
    .btn-add:hover { background: #174ca8; }
    .btn-cancel { background: white; color: #374151; border: 1px solid #d1d5db; padding: 12px 25px; border-radius: 8px; font-size: 15px; cursor: pointer; margin-top: 20px; margin-left: 10px; }
    .msg { margin-top: 10px; font-size: 14px; }
    .msg-success { color: green; }
    .msg-error { color: red; }
</style>

<div class="page-title">Add Users</div>

<div class="form-box">
    <label class="label">Name</label>
    <asp:TextBox ID="txtName" runat="server" CssClass="input" placeholder="Enter your name" />

    <label class="label">Phone</label>
    <asp:TextBox ID="txtPhone" runat="server" CssClass="input" placeholder="05XXXXXXXX" />

    <label class="label">Email</label>
    <asp:TextBox ID="txtEmail" runat="server" CssClass="input" placeholder="example@email.com" />

    <label class="label">Password</label>
    <asp:TextBox ID="txtPassword" runat="server" CssClass="input" TextMode="Password" placeholder="••••••••" />

    <asp:Button ID="btnAdd" runat="server" Text="Add User" CssClass="btn-add" OnClick="btnAdd_Click" />
    <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn-cancel" OnClick="btnCancel_Click" CausesValidation="false" />

    <asp:Label ID="lblMsg" runat="server" CssClass="msg" />
</div>

</asp:Content>