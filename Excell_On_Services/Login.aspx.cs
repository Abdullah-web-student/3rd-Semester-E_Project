using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;


namespace Excell_On_Services
{
    public partial class Login : System.Web.UI.Page
    {
        SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["dbConn"].ConnectionString);
        protected void Page_Load(object sender, EventArgs e)
        {
            //if (Session["Admin"] != null)
            //{
            //    Response.Redirect("Dashboard.aspx");
            //}

        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            try
            {


                string username = txtUsername.Text;
                string password = txtPassword.Text;
                conn.Open();
                SqlCommand cmd = new SqlCommand("SELECT * FROM users WHERE Username = '" + username + "' and PasswordHash = '" + password + "'", conn);
                SqlDataReader reader = cmd.ExecuteReader();


                if (reader.HasRows)
                {
                    Label1.Text = "Successfull";

                    //Session["admin_loggedin"] = "ok";
                    //Response.Redirect("Dashboard.aspx");

                }
                else
                {
                    Label1.Text = "Wrong Credentials";
                    //MessageBox.Show("Invalid username or password");
                }

                conn.Close();




            }

            catch (Exception ex)
            {
                 //MessageBox.Show("Invalid username or password");
                Label1.Text = ex.ToString();
            }

        }
    }
}