using System;
using System.Web.UI;

namespace Stylio_Salon
{
    public partial class SalonSettings : Page
    {
        protected int CurrentSalonId
        {
            get { return Session["SalonAdminId"] != null ? Convert.ToInt32(Session["SalonAdminId"]) : 0; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["IsSalonAdminLoggedIn"] == null || !(bool)Session["IsSalonAdminLoggedIn"] || CurrentSalonId <= 0)
            {
                Response.Redirect("SalonLogin.aspx");
                return;
            }

            if (!IsPostBack)
            {
                lblTopbarSalonName.Text = (Session["SalonAdminSalonName"] != null ? Session["SalonAdminSalonName"].ToString() : "My Salon") + " — Salon Owner Panel";
                lblAdminName.Text = Session["SalonAdminName"] != null ? Session["SalonAdminName"].ToString() : "Owner";
                txtLoginEmail.Text = Session["SalonAdminEmail"] != null ? Session["SalonAdminEmail"].ToString() : "";
            }
        }

        protected void btnChangePassword_Click(object sender, EventArgs e)
        {
            string cur = txtCurrentPassword.Text.Trim();
            string next = txtNewPassword.Text.Trim();
            string confirm = txtConfirmPassword.Text.Trim();

            if (string.IsNullOrEmpty(cur) || string.IsNullOrEmpty(next))
            {
                ShowStatus("Please enter both current and new passwords.", false);
                return;
            }

            if (next != confirm)
            {
                ShowStatus("New password and confirm password do not match.", false);
                return;
            }

            bool ok = Db.ChangeSalonAdminPassword(CurrentSalonId, cur, next);
            if (ok)
            {
                ShowStatus("Salon owner password updated successfully!", true);
                txtCurrentPassword.Text = "";
                txtNewPassword.Text = "";
                txtConfirmPassword.Text = "";
            }
            else
            {
                ShowStatus("Current password is incorrect.", false);
            }
        }

        private void ShowStatus(string message, bool isSuccess)
        {
            lblStatusMsg.Text = Server.HtmlEncode(message);
            lblStatusMsg.CssClass = isSuccess ? "salon-alert-success" : "salon-alert-error";
            lblStatusMsg.Visible = true;
        }

        protected void btnNavLogout_Click(object sender, EventArgs e)
        {
            Response.Redirect("SalonLogin.aspx?logout=1");
        }
    }
}
