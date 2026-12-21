using System;
using System.Data;
using System.Web.UI;

namespace Stylio_Salon
{
    public partial class SalonLogin : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["logout"] == "1")
                {
                    Session.Remove("IsSalonAdminLoggedIn");
                    Session.Remove("SalonAdminId");
                    Session.Remove("SalonAdminName");
                    Session.Remove("SalonAdminSalonName");
                    Session.Remove("SalonAdminEmail");
                }

                if (Session["IsSalonAdminLoggedIn"] != null && (bool)Session["IsSalonAdminLoggedIn"] && Session["SalonAdminId"] != null)
                {
                    Response.Redirect("SalonDashboard.aspx");
                    return;
                }

                BindSalonHints();
            }
        }

        private void BindSalonHints()
        {
            try
            {
                DataTable dt = Db.GetSalonListForLoginHint();
                rptSalonHints.DataSource = dt;
                rptSalonHints.DataBind();
            }
            catch
            {
                pnlHintBox.Visible = false;
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text.Trim();

            if (string.IsNullOrEmpty(email) || string.IsNullOrEmpty(password))
            {
                lblErrorMessage.Text = "Please enter your Salon Name / ID / Email and Password.";
                lblErrorMessage.Visible = true;
                return;
            }

            DataRow row = Db.ValidateSalonAdmin(email, password);
            if (row != null)
            {
                Session["IsSalonAdminLoggedIn"] = true;
                Session["SalonAdminId"] = Convert.ToInt32(row["SalonId"]);
                Session["SalonAdminName"] = row["OwnerName"].ToString();
                Session["SalonAdminSalonName"] = row["SalonName"].ToString();
                Session["SalonAdminEmail"] = row["Email"].ToString();

                Response.Redirect("SalonDashboard.aspx");
            }
            else
            {
                lblErrorMessage.Text = "Invalid Salon Email or Password. Please try again.";
                lblErrorMessage.Visible = true;
                BindSalonHints();
            }
        }
    }
}
