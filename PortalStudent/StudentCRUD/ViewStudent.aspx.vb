Imports System.Data.SqlClient
Imports System.Configuration

Partial Class ViewStudent
    Inherits System.Web.UI.Page

    Dim con As New SqlConnection(ConfigurationManager.ConnectionStrings("StudentDB").ConnectionString)

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load
        If Not IsPostBack Then
            Dim idStr As String = Request.QueryString("StudentID")
            Dim studentID As Integer
            If Integer.TryParse(idStr, studentID) Then
                LoadStudent(studentID)
            Else
                Response.Redirect("Student.aspx")
            End If
        End If
    End Sub

    Private Sub LoadStudent(ByVal studentID As Integer)
        Dim cmd As New SqlCommand("SELECT * FROM Students WHERE StudentID=@StudentID", con)
        cmd.Parameters.AddWithValue("@StudentID", studentID)
        Dim da As New SqlDataAdapter(cmd)
        Dim dt As New DataTable()
        da.Fill(dt)

        If dt.Rows.Count = 1 Then
            Dim row = dt.Rows(0)
            lblStudentID.Text = row("StudentID").ToString()
            lblFirstName.Text = row("FirstName").ToString()
            lblMiddleName.Text = row("MiddleName").ToString()
            lblLastName.Text = row("LastName").ToString()
            lblGender.Text = row("Gender").ToString()
            lblDOB.Text = Convert.ToDateTime(row("DateOfBirth")).ToString("yyyy-MM-dd")
        Else
            Response.Redirect("Student.aspx")
        End If
    End Sub

    Protected Sub btnBack_Click(ByVal sender As Object, ByVal e As EventArgs)
        Response.Redirect("Student.aspx")
    End Sub
End Class