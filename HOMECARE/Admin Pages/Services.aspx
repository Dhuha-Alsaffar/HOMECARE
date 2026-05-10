<%@ Page Title="Manage Services" Language="C#" MasterPageFile="~/Admin Pages/Admin.Master" AutoEventWireup="true" CodeBehind="Services.aspx.cs" Inherits="HOMECARE.Admin_Pages.Services" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
    .page-title { font-size: 36px; font-weight: bold; color: #1a237e; padding: 30px 40px 10px; }
    .add-btn { margin: 10px 40px 20px; background: #1e5cc8; color: white; border: none; padding: 12px 25px; border-radius: 8px; font-size: 15px; font-weight: bold; cursor: pointer; }
    .add-btn:hover { background: #174ca8; }
    .table-container { margin: 0 40px; background: white; border-radius: 16px; padding: 20px; box-shadow: 0 4px 15px rgba(0,0,0,0.08); }
    table { width: 100%; border-collapse: collapse; }
    th { text-align: left; padding: 12px 15px; font-weight: bold; color: #1f2937; border-bottom: 2px solid #f0f0f0; }
    td { padding: 14px 15px; border-bottom: 1px solid #f0f0f0; color: #374151; }
    .service-name { font-weight: bold; }
    .service-desc { font-size: 13px; color: #888; }
    .available { background: #d1fae5; color: #065f46; padding: 5px 12px; border-radius: 20px; font-size: 13px; font-weight: bold; }
    .unavailable { background: #fee2e2; color: #991b1b; padding: 5px 12px; border-radius: 20px; font-size: 13px; font-weight: bold; }
    .btn-edit { background: #eff6ff; color: #1e5cc8; border: 1px solid #bfdbfe; padding: 6px 14px; border-radius: 8px; cursor: pointer; }
    .btn-delete { background: #fff1f2; color: #e11d48; border: 1px solid #fecdd3; padding: 6px 14px; border-radius: 8px; cursor: pointer; margin-left: 5px; }
    .btn-save { background: #d1fae5; color: #065f46; border: 1px solid #6ee7b7; padding: 6px 14px; border-radius: 8px; cursor: pointer; }
    .btn-cancel2 { background: #f3f4f6; color: #374151; border: 1px solid #d1d5db; padding: 6px 14px; border-radius: 8px; cursor: pointer; margin-left: 5px; }
    .edit-input { padding: 6px; border: 1px solid #d1d5db; border-radius: 6px; width: 90%; }
</style>

<div class="page-title">Manage Services</div>

<asp:Button ID="btnAdd" runat="server" Text="+ Add Service" CssClass="add-btn" OnClick="btnAdd_Click" />

<div class="table-container">
    <asp:GridView ID="gvServices" runat="server" AutoGenerateColumns="False" Width="100%" 
        OnRowCommand="gvServices_RowCommand"
        OnRowEditing="gvServices_RowEditing"
        OnRowCancelingEdit="gvServices_RowCancelingEdit"
        OnRowUpdating="gvServices_RowUpdating"
        DataKeyNames="ServiceID">
        <Columns>
            <asp:TemplateField HeaderText="Service Name">
                <ItemTemplate>
                    <div class="service-name"><%# Eval("ServiceName") %></div>
                    <div class="service-desc"><%# Eval("Description") %></div>
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="txtName" runat="server" Text='<%# Eval("ServiceName") %>' CssClass="edit-input" />
                    <asp:TextBox ID="txtDesc" runat="server" Text='<%# Eval("Description") %>' CssClass="edit-input" style="margin-top:5px;" />
                </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Price">
                <ItemTemplate><%# Eval("Price") %> SAR</ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="txtPrice" runat="server" Text='<%# Eval("Price") %>' CssClass="edit-input" />
                </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Duration">
                <ItemTemplate><%# Eval("Duration") %></ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="txtDuration" runat="server" Text='<%# Eval("Duration") %>' CssClass="edit-input" />
                </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Status">
                <ItemTemplate>
                    <span class='<%# GetStatusClass(Convert.ToInt32(Eval("ServiceID"))) %>'>
                        <%# GetStatus(Convert.ToInt32(Eval("ServiceID"))) %>
                    </span>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Actions">
                <ItemTemplate>
                    <asp:LinkButton ID="btnEdit" runat="server" CommandName="Edit" CssClass="btn-edit">✏ Edit</asp:LinkButton>
                    <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteService" CommandArgument='<%# Eval("ServiceID") %>' CssClass="btn-delete" OnClientClick="return confirm('Are you sure?')">🗑 Delete</asp:LinkButton>
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:LinkButton ID="btnSave" runat="server" CommandName="Update" CssClass="btn-save">💾 Save</asp:LinkButton>
                    <asp:LinkButton ID="btnCancel" runat="server" CommandName="Cancel" CssClass="btn-cancel2">✖ Cancel</asp:LinkButton>
                </EditItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>
</div>

</asp:Content>