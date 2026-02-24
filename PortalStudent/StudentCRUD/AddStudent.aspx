<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="AddStudent.aspx.vb" Inherits="StudentCRUD.AddStudent" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Datamex SIS | Add Student</title>
    <style type="text/css">
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 0;
        }
        .header {
            background-color: #800000;
            color: white;
            padding: 15px;
            text-align: center;
            border-bottom: 4px solid #FFD700;
        }
        .form-card {
            width: 450px;
            margin: 40px auto;
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }
        h2 {
            color: #800000;
            text-align: center;
            margin-bottom: 25px;
            font-size: 24px;
            border-bottom: 2px solid #eee;
            padding-bottom: 10px;
        }
        table {
            width: 100%;
        }
        td {
            padding: 10px 5px;
            color: #333;
            font-weight: 500;
        }
        /* Style for the input fields */
        .input-field {
            width: 100%;
            padding: 8px;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box; /* Prevents overflow */
        }
        .button-container {
            text-align: center;
            margin-top: 30px;
        }
        .btn {
            padding: 10px 25px;
            border: none;
            border-radius: 5px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.2s;
        }
        .btn-save {
            background-color: #800000;
            color: white;
            margin-right: 10px;
        }
        .btn-save:hover { background-color: #a00000; }
        .btn-cancel {
            background-color: #6c757d;
            color: white;
        }
        .btn-cancel:hover { background-color: #5a6268; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="header">
            <h1>DATAMEX COLLEGE</h1>
        </div>

        <div class="form-card">
            <h2>Add New Student</h2>
            <table>
                <tr>
                    <td>First Name:</td>
                    <td><asp:TextBox ID="txtFirstName" runat="server" CssClass="input-field" placeholder="Juan" /></td>
                </tr>
                <tr>
                    <td>Middle Name:</td>
                    <td><asp:TextBox ID="txtMiddleName" runat="server" CssClass="input-field" placeholder="Protacio" /></td>
                </tr>
                <tr>
                    <td>Last Name:</td>
                    <td><asp:TextBox ID="txtLastName" runat="server" CssClass="input-field" placeholder="Dela Cruz" /></td>
                </tr>
                <tr>
                    <td>Gender:</td>
                    <td>
                        <asp:DropDownList ID="ddlGender" runat="server" CssClass="input-field">
                            <asp:ListItem Value="">-- Select --</asp:ListItem>
                            <asp:ListItem>Male</asp:ListItem>
                            <asp:ListItem>Female</asp:ListItem>
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td>Date of Birth:</td>
                    <td><asp:TextBox ID="txtDOB" runat="server" TextMode="Date" CssClass="input-field" /></td>
                </tr>
            </table>

            <div class="button-container">
                <asp:Button ID="btnSave" runat="server" Text="Save Record" OnClick="btnSave_Click" CssClass="btn btn-save" />
                <asp:Button ID="btnCancel" runat="server" Text="Cancel" OnClick="btnCancel_Click" CssClass="btn btn-cancel" />
            </div>
        </div>
    </form>
</body>
</html>