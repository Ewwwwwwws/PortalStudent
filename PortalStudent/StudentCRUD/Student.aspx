<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="Student.aspx.vb" Inherits="StudentCRUD.Student" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Datamex SIS | Student List</title>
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
        .container {
            width: 90%;
            margin: 30px auto;
            background: white;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }

        /* FLEXBOX: Now handles the title, back button, and add button */
        .top-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
            border-bottom: 2px solid #f4f4f4;
            padding-bottom: 15px;
        }

        .left-section {
            display: flex;
            align-items: center;
            gap: 15px; /* Space between Back button and Title */
        }

        h2 { color: #800000; margin: 0; }
        
        /* Back Button Style */
        .btn-back {
            text-decoration: none;
            color: #666;
            font-weight: bold;
            font-size: 14px;
            padding: 8px 12px;
            border: 1px solid #ccc;
            border-radius: 4px;
            background-color: #fff;
            transition: 0.3s;
        }
        .btn-back:hover {
            background-color: #f0f0f0;
            color: #800000;
            border-color: #800000;
        }

        .btn-add {
            background-color: #800000;
            color: white;
            padding: 12px 24px;
            border: none;
            border-radius: 5px;
            text-decoration: none;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
        }
        .btn-add:hover {
            background-color: #a00000;
            box-shadow: 0 2px 5px rgba(0,0,0,0.2);
        }

        /* GridView Styling */
        .mGrid {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }
        .mGrid th {
            background-color: #800000;
            color: white;
            padding: 12px;
            text-align: left;
            text-transform: uppercase;
            font-size: 13px;
        }
        .mGrid td {
            padding: 12px;
            border-bottom: 1px solid #ddd;
            color: #333;
        }
        .alt-row { background-color: #f9f9f9; }

        .action-btn {
            padding: 6px 12px;
            margin-right: 4px;
            border-radius: 4px;
            border: none;
            color: white;
            font-size: 11px;
            font-weight: bold;
            cursor: pointer;
        }
        .btn-view { background-color: #17a2b8; }
        .btn-edit { background-color: #ffc107; color: #212529; }
        .btn-delete { background-color: #dc3545; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="header">
            <h1>DATAMEX COLLEGE</h1>
        </div>

        <div class="container">
            <div class="top-bar">
                <div class="left-section">
                    <asp:HyperLink ID="lnkBack" runat="server" NavigateUrl="home.aspx" CssClass="btn-back">
                        &larr; Back to Home
                    </asp:HyperLink>
                    <h2>Student Records</h2>
                </div>
                
                <asp:Button ID="btnAddStudent" runat="server" Text="+ ADD NEW STUDENT" 
                    OnClick="btnAddStudent_Click" CssClass="btn-add" />
            </div>

            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
                OnRowCommand="GridView1_RowCommand" CssClass="mGrid">
                <AlternatingRowStyle CssClass="alt-row" />
                <Columns>
                    <asp:BoundField DataField="StudentID" HeaderText="ID" />
                    <asp:BoundField DataField="FirstName" HeaderText="First Name" />
                    <asp:BoundField DataField="MiddleName" HeaderText="Middle Name" />
                    <asp:BoundField DataField="LastName" HeaderText="Last Name" />
                    <asp:BoundField DataField="Gender" HeaderText="Gender" />
                    <asp:BoundField DataField="DateOfBirth" HeaderText="Date of Birth" DataFormatString="{0:yyyy-MM-dd}" />

                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <asp:Button ID="btnView" runat="server" CommandName="View" 
                                CommandArgument='<%# Eval("StudentID") %>' Text="View" CssClass="action-btn btn-view" />
                            
                            <asp:Button ID="btnUpdate" runat="server" CommandName="UpdateRow" 
                                CommandArgument='<%# Eval("StudentID") %>' Text="Update" CssClass="action-btn btn-edit" />
                            
                            <asp:Button ID="btnDelete" runat="server" CommandName="DeleteRow" 
                                CommandArgument='<%# Eval("StudentID") %>' Text="Delete" 
                                OnClientClick="return confirm('Confirm Deletion?');" 
                                CssClass="action-btn btn-delete" />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </form>
</body>
</html>