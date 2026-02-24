<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="Home.aspx.vb" Inherits="StudentCRUD.Home" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Datamex SIS | Home</title>
    <style type="text/css">
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f4f4f4;
        }
        /* Datamex Maroon Header */
        .header {
            background-color: #800000;
            color: #ffffff;
            padding: 15px 30px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            border-bottom: 4px solid #FFD700; /* Gold accent line */
        }
        .main-container {
            display: flex;
            min-height: 90vh;
        }
        /* Navigation Sidebar */
        .sidebar {
            width: 250px;
            background-color: #333;
            color: white;
            padding-top: 20px;
        }
        .content {
            flex-grow: 1;
            padding: 40px;
            text-align: center;
        }
        /* Button Styling */
        .btn-maroon {
            background-color: #800000;
            color: white;
            padding: 20px 40px;
            text-decoration: none;
            font-size: 1.2em;
            font-weight: bold;
            border-radius: 8px;
            display: inline-block;
            transition: 0.3s;
            border: 2px solid #800000;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
        }
        .btn-maroon:hover {
            background-color: #ffffff;
            color: #800000;
            cursor: pointer;
        }
        .welcome-text {
            color: #800000;
            margin-bottom: 30px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        
        <div class="header">
            <div style="font-size: 24px; font-weight: bold;">DATAMEX COLLEGE</div>
            <div>Student Information System v1.0</div>
        </div>

        <div class="main-container">
            <div class="sidebar">
                <div style="padding: 10px 20px; font-size: 0.9em; opacity: 0.7;">MAIN NAVIGATION</div>
                <hr style="border: 0.1px solid #444;" />
            </div>

            <div class="content">
                <h1 class="welcome-text">Welcome to the Student Portal</h1>
                <p>Please select an action below to manage records.</p>
                
                <br /><br />

                <asp:HyperLink ID="lnkStudentInfo" runat="server" 
                    NavigateUrl="student.aspx" 
                    CssClass="btn-maroon">
                    BASIC PERSONAL INFORMATION
                </asp:HyperLink>

            </div>
        </div>

    </form>
</body>
</html>