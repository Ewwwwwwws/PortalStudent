Imports System.Data.SqlClient
Imports System.Configuration

Partial Class UpdateStudent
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
            hfStudentID.Value = row("StudentID").ToString()
            txtFirstName.Text = row("FirstName").ToString()
            txtMiddleName.Text = row("MiddleName").ToString()
            txtLastName.Text = row("LastName").ToString()
            ddlGender.SelectedValue = row("Gender").ToString()
            txtDOB.Text = Convert.ToDateTime(row("DateOfBirth")).ToString("yyyy-MM-dd")
        Else
            Response.Redirect("Student.aspx")
        End If
    End Sub

    Protected Sub btnSave_Click(ByVal sender As Object, ByVal e As EventArgs)
        Dim dob As Date
        If Not Date.TryParse(txtDOB.Text, dob) Then
            ' Handle invalid date error
            Return
        End If

        Dim cmd As New SqlCommand("UPDATE Students SET FirstName=@FirstName, MiddleName=@MiddleName, LastName=@LastName, Gender=@Gender, DateOfBirth=@DOB WHERE StudentID=@StudentID", con)
        cmd.Parameters.AddWithValue("@FirstName", txtFirstName.Text)
        cmd.Parameters.AddWithValue("@MiddleName", txtMiddleName.Text)
        cmd.Parameters.AddWithValue("@LastName", txtLastName.Text)
        cmd.Parameters.AddWithValue("@Gender", ddlGender.SelectedValue)
        cmd.Parameters.AddWithValue("@DOB", dob)
        cmd.Parameters.AddWithValue("@StudentID", hfStudentID.Value)

        con.Open()
        cmd.ExecuteNonQuery()
        con.Close()

        Response.Redirect("Student.aspx")
    End Sub

    Protected Sub btnCancel_Click(ByVal sender As Object, ByVal e As EventArgs)
        Response.Redirect("Student.aspx")
    End Sub
End Class