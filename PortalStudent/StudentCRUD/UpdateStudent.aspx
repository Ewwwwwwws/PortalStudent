<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="UpdateStudent.aspx.vb" Inherits="StudentCRUD.UpdateStudent" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server"><title>Update Student</title></head>
<body>
    <form id="form1" runat="server">
        <h2>Update Student</h2>
        <asp:HiddenField ID="hfStudentID" runat="server" />
        <table>
            <tr><td>First Name:</td><td><asp:TextBox ID="txtFirstName" runat="server" /></td></tr>
            <tr><td>Middle Name:</td><td><asp:TextBox ID="txtMiddleName" runat="server" /></td></tr>
            <tr><td>Last Name:</td><td><asp:TextBox ID="txtLastName" runat="server" /></td></tr>
            <tr><td>Gender:</td><td>
                <asp:DropDownList ID="ddlGender" runat="server">
                    <asp:ListItem>Male</asp:ListItem>
                    <asp:ListItem>Female</asp:ListItem> 
                </asp:DropDownList>
            </td></tr>
            <tr><td>Date of Birth:</td><td><asp:TextBox ID="txtDOB" runat="server" TextMode="Date" /></td></tr>
        </table>
        <asp:Button ID="btnSave" runat="server" Text="Save Changes" OnClick="btnSave_Click" />
        <asp:Button ID="btnCancel" runat="server" Text="Cancel" OnClick="btnCancel_Click" />
    </form>
</body>
</html>