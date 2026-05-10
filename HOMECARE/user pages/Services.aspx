<%@ Page Title="Services" Language="C#" MasterPageFile="~/User Pages/User.Master" AutoEventWireup="true" CodeBehind="Services.aspx.cs" Inherits="HOMECARE.Services" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="section">
        <h2>Available Services</h2>
        <p class="subtitle">Choose a service and continue booking</p>

        <asp:GridView ID="gvServices" runat="server" AutoGenerateColumns="False"
    DataKeyNames="ServiceID"
    OnRowCommand="gvServices_RowCommand"
            Style="margin:auto; background:white; border-radius:12px; overflow:hidden; width:85%;">
            <Columns>
                <asp:BoundField DataField="ServiceName" HeaderText="Service" />
                <asp:BoundField DataField="Description" HeaderText="Description" />
                <asp:BoundField DataField="Duration" HeaderText="Duration" />
                <asp:BoundField DataField="Price" HeaderText="Price SAR" />
                <asp:ButtonField ButtonType="Button" Text="Book" CommandName="BookService"/>
            </Columns>
        </asp:GridView>
    </section>

</asp:Content>
