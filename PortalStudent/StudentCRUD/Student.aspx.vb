Imports System.Data.SqlClient
Imports System.Configuration

Partial Class Student
    Inherits System.Web.UI.Page

    ' Connection to the database
    Dim con As New SqlConnection(ConfigurationManager.ConnectionStrings("StudentDB").ConnectionString)

    ' Page load
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load
        If Not IsPostBack Then
            LoadData()
        End If
    End Sub

    ' Load all students into the GridView
    Private Sub LoadData()
        Dim cmd As New SqlCommand("SELECT * FROM Students", con)
        Dim da As New SqlDataAdapter(cmd)
        Dim dt As New DataTable()
        da.Fill(dt)
        GridView1.DataSource = dt
        GridView1.DataBind()
    End Sub

    Protected Sub btnAddStudent_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnAddStudent.Click
        ' Redirect to AddStudent page
        Response.Redirect("AddStudent.aspx")
    End Sub

    ' GridView RowCommand (View, Update, Delete)
    Protected Sub GridView1_RowCommand(ByVal sender As Object, ByVal e As GridViewCommandEventArgs)
        Dim studentID As Integer = Convert.ToInt32(e.CommandArgument)

        If e.CommandName = "View" Then
            Response.Redirect("ViewStudent.aspx?StudentID=" & studentID)
        ElseIf e.CommandName = "UpdateRow" Then
            Response.Redirect("UpdateStudent.aspx?StudentID=" & studentID)
        ElseIf e.CommandName = "DeleteRow" Then
            Dim cmd As New SqlCommand("DELETE FROM Students WHERE StudentID=@StudentID", con)
            cmd.Parameters.AddWithValue("@StudentID", studentID)
            con.Open()
            cmd.ExecuteNonQuery()
            con.Close()

            ' Reload GridView after deletion
            LoadData()
        End If
    End Sub
End Class