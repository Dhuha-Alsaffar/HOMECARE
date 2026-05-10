<%@ Page Title="Profile" Language="C#" MasterPageFile="~/User Pages/User.Master" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="HOMECARE.Profile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="form-container">
        <div class="form-box">
            <h2>Edit Profile</h2>

            <asp:Label runat="server" Text="Name" CssClass="label"></asp:Label>
            <asp:TextBox ID="txtName" runat="server" CssClass="input"></asp:TextBox>

            <asp:Label runat="server" Text="Email" CssClass="label"></asp:Label>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="input"></asp:TextBox>

            <asp:Label runat="server" Text="Phone" CssClass="label"></asp:Label>
            <asp:TextBox ID="txtPhone" runat="server" CssClass="input" MaxLength="12"></asp:TextBox>

            <asp:Label runat="server" Text="Password" CssClass="label"></asp:Label>
            <asp:TextBox ID="txtPassword" runat="server" CssClass="input" TextMode="Password"></asp:TextBox>

            <asp:Label ID="lblMessage" runat="server"></asp:Label>

            <br />
            <asp:Button ID="btnSave" runat="server" Text="Save Changes" CssClass="btn" OnClick="btnSave_Click" />
        </div>
    </div>

</asp:Content>