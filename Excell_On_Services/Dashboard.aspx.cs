using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
using System.Data;

namespace Excell_On_Services
{
    public partial class Dashboard : System.Web.UI.Page
    {
        SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["dbConn"].ConnectionString);
        protected void Page_Load(object sender, EventArgs e)
        {
            //if (Session["admin_loggedin"] == null)
            //{
            //    Response.Redirect("login.aspx");
            //}

            try {

                string query = @"
SELECT 
    (SELECT COUNT(*) FROM Clients) AS TotalClients,
    (SELECT COUNT(*) FROM Employees WHERE Status = 'Active') AS TotalEmployees,
    (SELECT COUNT(*) FROM Services) AS TotalServices,
    (SELECT COUNT(*) FROM Departments) AS TotalDepartments";


                SqlCommand cmd = new SqlCommand(query, conn);

                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                int totalClients = 0, totalEmployees = 0, totalServices = 0, totalDepartments = 0;

                if (reader.Read())
                {
                    totalClients = reader.GetInt32(reader.GetOrdinal("TotalClients"));
                    totalEmployees = reader.GetInt32(reader.GetOrdinal("TotalEmployees"));
                    totalServices = reader.GetInt32(reader.GetOrdinal("TotalServices"));
                    totalDepartments = reader.GetInt32(reader.GetOrdinal("TotalDepartments"));
                }

                conn.Close();

                Label2.Text = totalClients.ToString();    
                Label3.Text = totalEmployees.ToString();    
                Label4.Text = totalServices.ToString();    
                Label5.Text = totalDepartments.ToString();    




            }

            catch (Exception ex)
            {
                Label1.Text = ex.ToString();
            }


            try
            {

                conn.Open();

                DataSet ds = new DataSet();

                string query = @"
        SELECT 
            c.ClientName, 
            c.ContactPerson, 
            s.ServiceName
        FROM ClientServices cs
        INNER JOIN Clients c ON cs.ClientID = c.ClientID
        INNER JOIN Services s ON cs.ServiceID = s.ServiceID";

                SqlCommand cmd = new SqlCommand(query, conn);

                SqlDataAdapter sda = new SqlDataAdapter(cmd);

                sda.Fill(ds, "ClientServiceDetails");

                GridView1.DataSource = ds.Tables["ClientServiceDetails"];
                GridView1.DataBind();

                conn.Close();

            }

            catch (Exception ex)
            {
                Label1.Text = ex.ToString();
            }


            try
            {
                conn.Open();

                DataSet ds = new DataSet();

                string query = @"
        SELECT TOP 5 
            c.ClientName,
            p.Amount, 
            p.PaymentDate, 
            p.Status
        FROM Payments p
        INNER JOIN Clients c ON p.ClientID = c.ClientID
        ORDER BY p.PaymentDate DESC";

                SqlCommand cmd = new SqlCommand(query, conn);

                SqlDataAdapter sda = new SqlDataAdapter(cmd);

                sda.Fill(ds, "Payments");

                GridView2.DataSource = ds.Tables["Payments"];
                GridView2.DataBind();

                conn.Close();
            }
            catch (Exception ex)
            {
                Label1.Text = ex.ToString();
            }


            try {

                string query = "SELECT COUNT(*) As PendingPayments FROM Payments where status = 'Pending'";

                SqlCommand cmd = new SqlCommand(query, conn);

                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                   int TotalPendingPayments = reader.GetInt32(reader.GetOrdinal("PendingPayments"));

                   Label6.Text = TotalPendingPayments.ToString();
                }

                conn.Close();


            }
            catch (Exception ex)
            {
                Label1.Text = ex.ToString();

            }

            try
            {
                conn.Open();

                string query = "SELECT SUM(Amount) FROM Payments WHERE Status = 'Paid' AND MONTH(PaymentDate) = MONTH(GETDATE())  AND YEAR(PaymentDate) = YEAR(GETDATE())";

                SqlCommand cmd = new SqlCommand(query, conn);

                object result = cmd.ExecuteScalar();

                if (result != DBNull.Value && result != null)
                {
                    decimal totalPaid = Convert.ToDecimal(result);
                    Label7.Text = totalPaid.ToString() + " Rs"; 
                }
                else
                {
                    Label7.Text = "0.00 Rs";
                }

                conn.Close();
            }
            catch (Exception ex)
            {
                Label1.Text = "Error: " + ex.Message;
            }


        }
    }
}