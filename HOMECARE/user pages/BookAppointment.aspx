<%@ Page Title="Book Appointment" Language="C#" MasterPageFile="~/User Pages/User.Master" AutoEventWireup="true" CodeBehind="BookAppointment.aspx.cs" Inherits="HOMECARE.BookAppointment" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <section class="section">
        <h2 style="text-align:center;">Schedule Your Service</h2>
        
        <div style="background: #fff; padding: 20px; border: 1px solid #ddd; border-radius: 8px; max-width: 800px; margin: 20px auto;">
            <table style="width: 100%;">
                <tr>
                    <td style="width: 50%; vertical-align: top; padding: 10px;">
                        <label><b>Select Date:</b></label>
                        <asp:Calendar ID="Calendar1" runat="server" Width="330px" BackColor="White" BorderColor="Black" BorderStyle="Solid" CellSpacing="1" Font-Names="Verdana" Font-Size="9pt" ForeColor="Black" Height="250px" NextPrevFormat="ShortMonth" 
                            OnSelectionChanged="Calendar1_SelectionChanged" 
                            OnDayRender="Calendar1_DayRender">
                            <DayHeaderStyle Font-Bold="True" Font-Size="8pt" ForeColor="#333333" Height="8pt" />
                            <DayStyle BackColor="#CCCCCC" />
                            <NextPrevStyle Font-Bold="True" Font-Size="8pt" ForeColor="White" />
                            <OtherMonthDayStyle ForeColor="#999999" />
                            <SelectedDayStyle BackColor="#333399" ForeColor="White" />
                            <TitleStyle BackColor="#333399" BorderStyle="Solid" Font-Bold="True" Font-Size="12pt" ForeColor="White" Height="12pt" />
                            <TodayDayStyle BackColor="#999999" ForeColor="White" />
                        </asp:Calendar>
                    </td>
                    
                    <td style="width: 50%; vertical-align: top; padding: 10px;">
                        <label><b>Select Time:</b></label>
                        <asp:DropDownList ID="DropDownList1" runat="server" Width="100%" Height="40px" style="margin-top:10px;" 
                            DataSourceID="SqlDataSource1" 
                            DataTextField="AvailableTime" 
                            DataValueField="AvailableTime" 
                            AppendDataBoundItems="true">
                            <asp:ListItem Text="-- Choose Time --" Value="0"></asp:ListItem>
                        </asp:DropDownList>
                        
                       <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:HomeCareConn %>" 
    SelectCommand="SELECT AvailableTime FROM Availability WHERE AvailableDate = @SelectedDate AND ServiceID = @ServiceID AND AvailableTime NOT IN (SELECT AppointmentTime FROM Appointments WHERE AppointmentDate = @SelectedDate)">
    <SelectParameters>
        <asp:ControlParameter ControlID="Calendar1" Name="SelectedDate" PropertyName="SelectedDate" />
        <asp:QueryStringParameter Name="ServiceID" QueryStringField="ServiceID" />
    </SelectParameters>
</asp:SqlDataSource>
                        
                        <asp:RequiredFieldValidator 
                            ID="rfvTime" 
                            runat="server" 
                            ControlToValidate="DropDownList1" 
                            InitialValue="0" 
                            ErrorMessage="Required!" 
                            ForeColor="Red" 
                            Display="Dynamic" />
                    </td>
                </tr>
            </table>

            <div style="text-align: center; margin-top: 20px;">
                <asp:Label ID="lblMessage" runat="server" ForeColor="Green"></asp:Label>
                <br /><br />
                <asp:Button ID="btnBook" runat="server" Text="Confirm Booking!" OnClick="btnBook_Click" 
                    BackColor="#3366CC" ForeColor="White" Width="200px" Height="45px" style="border:none; border-radius:5px; cursor:pointer;" />
            </div>
        </div>
    </section>
</asp:Content>
