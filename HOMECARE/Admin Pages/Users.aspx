<%@ Page Title="Manage Users" Language="C#" MasterPageFile="~/Admin Pages/Admin.Master" AutoEventWireup="true" CodeBehind="Users.aspx.cs" Inherits="HOMECARE.Admin_Pages.Users" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
    .page-title { font-size: 36px; font-weight: bold; color: #1a237e; padding: 30px 40px 10px; }
    .top-bar { display: flex; align-items: center; gap: 15px; margin: 10px 40px 20px; }
    .search-box { display: flex; align-items: center; border: 1px solid #ccc; border-radius: 25px; padding: 8px 15px; background: white; width: 250px; }
    .search-box input { border: none; outline: none; font-size: 15px; width: 100%; }
    .add-btn { background: #1e5cc8; color: white; border: none; padding: 10px 20px; border-radius: 8px; font-size: 15px; font-weight: bold; cursor: pointer; }
    .add-btn:hover { background: #174ca8; }
    .table-container { margin: 0 40px; background: white; border-radius: 16px; padding: 20px; box-shadow: 0 4px 15px rgba(0,0,0,0.08); }
    table { width: 100%; border-collapse: collapse; }
    th { text-align: left; padding: 12px 15px; font-weight: bold; color: #1f2937; border-bottom: 2px solid #f0f0f0; }
    td { padding: 14px 15px; border-bottom: 1px solid #f0f0f0; color: #374151; }
    .status { padding: 5px 12px; border-radius: 20px; font-size: 13px; font-weight: bold; }
    .active { background: #d1fae5; color: #065f46; }
    .inactive { background: #fee2e2; color: #991b1b; }
    .btn-edit { background: #eff6ff; color: #1e5cc8; border: 1px solid #bfdbfe; padding: 6px 14px; border-radius: 8px; cursor: pointer; }
    .btn-delete { background: #fff1f2; color: #e11d48; border: 1px solid #fecdd3; padding: 6px 14px; border-radius: 8px; cursor: pointer; margin-left: 5px; }
    .edit-input { padding: 6px; border: 1px solid #d1d5db; border-radius: 6px; width: 90%; }
    .btn-save { background: #d1fae5; color: #065f46; border: 1px solid #6ee7b7; padding: 6px 14px; border-radius: 8px; cursor: pointer; }
    .btn-cancel2 { background: #f3f4f6; color: #374151; border: 1px solid #d1d5db; padding: 6px 14px; border-radius: 8px; cursor: pointer; margin-left: 5px; }
</style>

<div class="page-title">Manage Users</div>

<div class="top-bar">
    <div class="search-box">
        <input type="text" placeholder="Search ..." id="searchInput" onkeyup="searchTable()" />
        <span>🔍</span>
    </div>
<asp:Button ID="btnAdd" runat="server" Text="Add User" CssClass="add-btn" OnClick="btnAdd_Click" />
</div>

<div class="table-container">
    <asp:GridView ID="gvUsers" runat="server" AutoGenerateColumns="False" Width="100%"
        OnRowCommand="gvUsers_RowCommand"
        OnRowEditing="gvUsers_RowEditing"
        OnRowCancelingEdit="gvUsers_RowCancelingEdit"
        OnRowUpdating="gvUsers_RowUpdating"
        DataKeyNames="UserID">
        <Columns>
            <asp:TemplateField HeaderText="Full Name">
                <ItemTemplate><%# Eval("Name") %></ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="txtName" runat="server" Text='<%# Eval("Name") %>' CssClass="edit-input" />
                </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Phone Number">
                <ItemTemplate><%# Eval("Phone") %></ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="txtPhone" runat="server" Text='<%# Eval("Phone") %>' CssClass="edit-input" />
                </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Actions">
                <ItemTemplate>
                    <asp:LinkButton ID="btnEdit" runat="server" CommandName="Edit" CssClass="btn-edit">✏ Edit</asp:LinkButton>
                    <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteUser" CommandArgument='<%# Eval("UserID") %>' CssClass="btn-delete" OnClientClick="return confirm('Are you sure?')">🗑 Delete</asp:LinkButton>
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:LinkButton ID="btnSave" runat="server" CommandName="Update" CssClass="btn-save">💾 Save</asp:LinkButton>
                    <asp:LinkButton ID="btnCancel" runat="server" CommandName="Cancel" CssClass="btn-cancel2">✖ Cancel</asp:LinkButton>
                </EditItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>
</div>

<script>
    function searchTable() {
        var input = document.getElementById("searchInput").value.toLowerCase();
        var rows = document.querySelectorAll("table tr:not(:first-child)");
        rows.forEach(function(row) {
            row.style.display = row.innerText.toLowerCase().includes(input) ? "" : "none";
        });
    }
</script>

</asp:Content>