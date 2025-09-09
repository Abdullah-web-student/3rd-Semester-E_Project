using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;
using System.Configuration;

namespace Excell_On_Services
{
    public partial class EmployeesManagement : System.Web.UI.Page
    {
        SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["dbConn"].ConnectionString);

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDepartments();
                LoadEmployees();
            }
        }

        private void LoadDepartments()
        {
            try
            {
                conn.Open();

                SqlCommand cmd = new SqlCommand("SELECT DepartmentID, DepartmentName FROM Departments", conn);
                SqlDataReader reader = cmd.ExecuteReader();

                ddlDepartmentFilter.Items.Clear();
                ddlDepartmentFilter.Items.Add(new ListItem("All Departments", ""));

                while (reader.Read())
                {
                    ddlDepartmentFilter.Items.Add(new ListItem(reader["DepartmentName"].ToString(), reader["DepartmentID"].ToString()));
                }

                conn.Close();
            }
            catch (Exception ex)
            {
                // Log or show error
            }
        }

        // Single event handler for all dropdown filters
        protected void ddlFilters_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadEmployees();
        }

        // Event handler for search box TextChanged with AutoPostBack
        protected void txtSearch_TextChanged(object sender, EventArgs e)
        {
            LoadEmployees();
        }

        private void LoadEmployees()
        {
            string query = @"
                SELECT 
                    e.EmployeeID,
                    e.FullName,
                    e.Designation,
                    d.DepartmentName,
                    e.ServiceType,
                    e.Email,
                    e.Phone,
                    e.Status
                FROM Employees e
                INNER JOIN Departments d ON e.DepartmentID = d.DepartmentID
                WHERE 1=1";

            List<SqlParameter> parameters = new List<SqlParameter>();

            if (!string.IsNullOrEmpty(ddlDepartmentFilter.SelectedValue))
            {
                query += " AND e.DepartmentID = @DepartmentID";
                parameters.Add(new SqlParameter("@DepartmentID", ddlDepartmentFilter.SelectedValue));
            }

            if (!string.IsNullOrEmpty(ddlServiceFilter.SelectedValue))
            {
                query += " AND e.ServiceType = @ServiceType";
                parameters.Add(new SqlParameter("@ServiceType", ddlServiceFilter.SelectedValue));
            }

            if (!string.IsNullOrEmpty(ddlStatusFilter.SelectedValue))
            {
                query += " AND e.Status = @Status";
                parameters.Add(new SqlParameter("@Status", ddlStatusFilter.SelectedValue));
            }

            if (!string.IsNullOrEmpty(txtSearch.Text.Trim()))
            {
                query += " AND (e.FullName LIKE @Search OR e.Email LIKE @Search OR e.Phone LIKE @Search OR e.Designation LIKE @Search)";
                parameters.Add(new SqlParameter("@Search", "%" + txtSearch.Text.Trim() + "%"));
            }

            try
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddRange(parameters.ToArray());

                SqlDataAdapter sda = new SqlDataAdapter(cmd);
                DataSet ds = new DataSet();
                sda.Fill(ds, "Employees");

                GridView1.DataSource = ds.Tables["Employees"];
                GridView1.DataBind();

                conn.Close();
            }
            catch (Exception ex)
            {
                // Log or display error
            }
        }
    }
}
