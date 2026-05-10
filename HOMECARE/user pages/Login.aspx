<%@ Page Title="Login" Language="C#" MasterPageFile="~/User Pages/User.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="HOMECARE.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="form-container">
        <div class="form-box">
            <h2>Welcome Back</h2>

            <asp:Label runat="server" Text="Email" CssClass="label"></asp:Label>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="input"></asp:TextBox>
            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtEmail"
                ErrorMessage="Email is required" CssClass="msg-error" Display="Dynamic" />

            <asp:Label runat="server" Text="Password" CssClass="label"></asp:Label>
            <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="input"></asp:TextBox>
            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtPassword"
                ErrorMessage="Password is required" CssClass="msg-error" Display="Dynamic" />

            <asp:Label ID="lblMessage" runat="server"></asp:Label>

            <br />
            <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn" OnClick="btnLogin_Click" />

            <p style="text-align:center; margin-top:18px;">
                Don’t have an account?
                <a href="SignUp.aspx" style="color:#1e5cc8; font-weight:bold;">Sign Up</a>
            </p>
        </div>
    </div>

</asp:Content>
