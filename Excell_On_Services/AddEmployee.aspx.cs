using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace Excell_On_Services
{
    public partial class AddEmployee : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDepartments();
            }
        }

        private void LoadDepartments()
        {
            string conStr = ConfigurationManager.ConnectionStrings["dbConn"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(conStr))
            {
                string query = "SELECT DepartmentID, DepartmentName FROM Departments";
                SqlCommand cmd = new SqlCommand(query, conn);
                conn.Open();

                SqlDataReader rdr = cmd.ExecuteReader();
                ddlDepartment.DataSource = rdr;
                ddlDepartment.DataTextField = "DepartmentName";
                ddlDepartment.DataValueField = "DepartmentID";
                ddlDepartment.DataBind();

                ddlDepartment.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select Department", ""));
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            string conStr = ConfigurationManager.ConnectionStrings["dbConn"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(conStr))
            {
                string query = @"INSERT INTO Employees 
    (FullName, Designation, Email, Phone, DepartmentID, ServiceType, Status) 
    VALUES 
    (@FullName, @Designation, @Email, @Phone, @DepartmentId, @ServiceType, @Status)";

                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@FullName", txtName.Text.Trim());
                cmd.Parameters.AddWithValue("@Designation", txtDesignation.Text.Trim());
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                cmd.Parameters.AddWithValue("@Phone", txtPhone.Text.Trim());
                cmd.Parameters.AddWithValue("@DepartmentId", ddlDepartment.SelectedValue);
                cmd.Parameters.AddWithValue("@ServiceType", ddlServiceType.SelectedValue);
                cmd.Parameters.AddWithValue("@Status", ddlStatus.SelectedValue);


                conn.Open();
                cmd.ExecuteNonQuery();

                lblMessage.Text = "Employee added successfully!";
                ClearForm();
            }
        }

        private void ClearForm()
        {
            txtName.Text = "";
            txtDesignation.Text = "";
            txtEmail.Text = "";
            txtPhone.Text = "";
            ddlDepartment.SelectedIndex = 0;
            ddlServiceType.SelectedIndex = 0;
            ddlStatus.SelectedIndex = 0;
        }

    }
}
