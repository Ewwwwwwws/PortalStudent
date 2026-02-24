<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="ViewStudent.aspx.vb" Inherits="StudentCRUD.ViewStudent" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Datamex SIS | View Student Profile</title>
    <style type="text/css">
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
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
        .profile-card {
            width: 500px;
            margin: 50px auto;
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 8px 20px rgba(0,0,0,0.15);
            border: 1px solid #ddd;
        }
        .profile-header {
            background-color: #f8f9fa;
            padding: 20px;
            border-bottom: 2px solid #800000;
            text-align: center;
        }
        .profile-header h2 {
            margin: 0;
            color: #800000;
            font-size: 22px;
            text-transform: uppercase;
        }
        .info-table {
            width: 100%;
            padding: 20px;
            border-spacing: 0;
        }
        .info-table td {
            padding: 12px 15px;
            border-bottom: 1px solid #f0f0f0;
        }
        .label-title {
            font-weight: bold;
            color: #555;
            width: 40%;
            font-size: 14px;
            text-transform: uppercase;
        }
        .label-value {
            color: #000;
            font-size: 16px;
        }
        .footer-actions {
            background-color: #f8f9fa;
            padding: 20px;
            text-align: center;
        }
        .btn-back {
            background-color: #800000;
            color: white;
            padding: 10px 30px;
            border: none;
            border-radius: 5px;
            font-weight: bold;
            cursor: pointer;
            text-decoration: none;
            transition: 0.3s;
        }
        .btn-back:hover {
            background-color: #a00000;
            box-shadow: 0 4px 8px rgba(0,0,0,0.2);
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="header">
            <h1>DATAMEX COLLEGE</h1>
        </div>

        <div class="profile-card">
            <div class="profile-header">
                <h2>Student Profile Details</h2>
            </div>

            <table class="info-table">
                <tr>
                    <td class="label-title">Student ID:</td>
                    <td class="label-value"><asp:Label ID="lblStudentID" runat="server" Font-Bold="True" ForeColor="#800000" /></td>
                </tr>
                <tr>
                    <td class="label-title">First Name:</td>
                    <td class="label-value"><asp:Label ID="lblFirstName" runat="server" /></td>
                </tr>
                <tr>
                    <td class="label-title">Middle Name:</td>
                    <td class="label-value"><asp:Label ID="lblMiddleName" runat="server" /></td>
                </tr>
                <tr>
                    <td class="label-title">Last Name:</td>
                    <td class="label-value"><asp:Label ID="lblLastName" runat="server" /></td>
                </tr>
                <tr>
                    <td class="label-title">Gender:</td>
                    <td class="label-value"><asp:Label ID="lblGender" runat="server" /></td>
                </tr>
                <tr>
                    <td class="label-title">Date of Birth:</td>
                    <td class="label-value"><asp:Label ID="lblDOB" runat="server" /></td>
                </tr>
            </table>

            <div class="footer-actions">
                <asp:Button ID="btnBack" runat="server" Text="Return to Masterlist" OnClick="btnBack_Click" CssClass="btn-back" />
            </div>
        </div>
    </form>
</body>
</html>