Imports System.Data.SqlClient
Imports System.Configuration

Partial Class AddStudent
    Inherits System.Web.UI.Page

    Dim con As New SqlConnection(ConfigurationManager.ConnectionStrings("StudentDB").ConnectionString)

    Protected Sub btnSave_Click(ByVal sender As Object, ByVal e As EventArgs)
        Dim dob As Date
        If Not Date.TryParse(txtDOB.Text, dob) Then
            ' Handle invalid date error (show message)
            Return
        End If

        Dim cmd As New SqlCommand("INSERT INTO Students (FirstName, MiddleName, LastName, Gender, DateOfBirth) VALUES (@FirstName,@MiddleName,@LastName,@Gender,@DOB)", con)
        cmd.Parameters.AddWithValue("@FirstName", txtFirstName.Text)
        cmd.Parameters.AddWithValue("@MiddleName", txtMiddleName.Text)
        cmd.Parameters.AddWithValue("@LastName", txtLastName.Text)
        cmd.Parameters.AddWithValue("@Gender", ddlGender.SelectedValue)
        cmd.Parameters.AddWithValue("@DOB", dob)

        con.Open()
        cmd.ExecuteNonQuery()
        con.Close()

        Response.Redirect("Student.aspx")
    End Sub

    Protected Sub btnCancel_Click(ByVal sender As Object, ByVal e As EventArgs)
        Response.Redirect("Student.aspx")
    End Sub
End Class