<%@ Page Title="Sign Up" Language="C#" MasterPageFile="~/User Pages/User.Master" AutoEventWireup="true" CodeBehind="SignUp.aspx.cs" Inherits="HOMECARE.SignUp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="form-container">
        <div class="form-box">
            <h2>Create Account</h2>

            <asp:Label runat="server" Text="Full Name" CssClass="label"></asp:Label>
            <asp:TextBox ID="txtName" runat="server" CssClass="input"></asp:TextBox>
            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtName"
                ErrorMessage="Name is required" CssClass="msg-error" Display="Dynamic" />

            <asp:Label runat="server" Text="Email" CssClass="label"></asp:Label>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="input"></asp:TextBox>
            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtEmail"
                ErrorMessage="Email is required" CssClass="msg-error" Display="Dynamic" />
            <asp:RegularExpressionValidator runat="server" ControlToValidate="txtEmail"
                ErrorMessage="Invalid email format" CssClass="msg-error" Display="Dynamic"
                ValidationExpression="^\S+@\S+\.\S+$" />

            <asp:Label runat="server" Text="Phone" CssClass="label"></asp:Label>
            <asp:TextBox ID="txtPhone" runat="server" CssClass="input" MaxLength="12"></asp:TextBox>
            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtPhone"
                ErrorMessage="Phone is required" CssClass="msg-error" Display="Dynamic" />

            <asp:Label runat="server" Text="Password" CssClass="label"></asp:Label>
            <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="input"></asp:TextBox>
            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtPassword"
                ErrorMessage="Password is required" CssClass="msg-error" Display="Dynamic" />

            <asp:Label runat="server" Text="Confirm Password" CssClass="label"></asp:Label>
            <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="input"></asp:TextBox>
            <asp:CompareValidator runat="server" ControlToValidate="txtConfirmPassword"
                ControlToCompare="txtPassword" ErrorMessage="Password does not match"
                CssClass="msg-error" Display="Dynamic" />

            <asp:Label ID="lblMessage" runat="server"></asp:Label>

            <br />
            <asp:Button ID="btnSignUp" runat="server" Text="Create Account" CssClass="btn" OnClick="btnSignUp_Click" />

            <p style="text-align:center; margin-top:18px;">
                Already have an account?
                <a href="Login.aspx" style="color:#1e5cc8; font-weight:bold;">Login</a>
            </p>
        </div>
    </div>

</asp:Content>