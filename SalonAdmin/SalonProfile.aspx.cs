using System;
using System.Data;
using System.IO;
using System.Web.UI;

namespace Stylio_Salon
{
    public partial class SalonProfile : Page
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
                LoadSalonProfile();
            }
        }

        private void LoadSalonProfile()
        {
            DataRow salon = Db.GetSalonById(CurrentSalonId);
            if (salon == null) return;

            string salonName = salon["SalonName"].ToString();
            string ownerName = salon["OwnerName"] != DBNull.Value ? salon["OwnerName"].ToString() : "";
            string phone = salon["PhoneNumber"] != DBNull.Value ? salon["PhoneNumber"].ToString() : "";
            string email = salon["Email"] != DBNull.Value ? salon["Email"].ToString() : "";
            string address = salon["Address"] != DBNull.Value ? salon["Address"].ToString() : "";
            string hours = salon["OpeningHour"] != DBNull.Value ? salon["OpeningHour"].ToString() : "";
            string desc = salon["SalonDescription"] != DBNull.Value ? salon["SalonDescription"].ToString() : "";
            string img = salon["SalonImage"] != DBNull.Value ? salon["SalonImage"].ToString() : "salon_stylio.png";

            ViewState["CurrentSalonImage"] = img;

            lblTopbarSalonName.Text = salonName + " — Salon Owner Panel";
            lblAdminName.Text = !string.IsNullOrEmpty(ownerName) ? ownerName : "Owner";

            lblPreviewName.Text = salonName;
            lblPreviewLocation.Text = address;
            lblPreviewHours.Text = hours;
            imgCurrentSalon.ImageUrl = Db.ResolveSalonImage(img);

            txtSalonName.Text = salonName;
            txtOwnerName.Text = ownerName;
            txtPhone.Text = phone;
            txtEmail.Text = email;
            txtAddress.Text = address;
            txtOpeningHour.Text = hours;
            txtDescription.Text = desc;
        }

        protected void btnSaveProfile_Click(object sender, EventArgs e)
        {
            string salonName = txtSalonName.Text.Trim();
            string ownerName = txtOwnerName.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string email = txtEmail.Text.Trim();
            string address = txtAddress.Text.Trim();
            string hours = txtOpeningHour.Text.Trim();
            string desc = txtDescription.Text.Trim();

            if (string.IsNullOrEmpty(salonName) || string.IsNullOrEmpty(ownerName) || string.IsNullOrEmpty(email) || string.IsNullOrEmpty(address))
            {
                ShowStatus("Salon Name, Owner Name, Email, and Address are required.", false);
                return;
            }

            string imageFile = ViewState["CurrentSalonImage"] != null ? ViewState["CurrentSalonImage"].ToString() : "salon_stylio.png";
            if (fuSalonImage.HasFile)
            {
                string ext = Path.GetExtension(fuSalonImage.FileName).ToLower();
                if (ext == ".jpg" || ext == ".jpeg" || ext == ".png" || ext == ".webp")
                {
                    string safeName = "salon_" + CurrentSalonId + "_" + Guid.NewGuid().ToString("N").Substring(0, 6) + ext;
                    string savePath = Server.MapPath("~/Images/" + safeName);
                    fuSalonImage.SaveAs(savePath);
                    imageFile = safeName;
                }
                else
                {
                    ShowStatus("Invalid image format. Please upload .jpg, .png, or .webp.", false);
                    return;
                }
            }

            bool updated = Db.UpdateSalonProfile(CurrentSalonId, salonName, ownerName, phone, email, address, hours, desc, imageFile);
            if (updated)
            {
                Session["SalonAdminSalonName"] = salonName;
                Session["SalonAdminName"] = ownerName;
                Session["SalonAdminEmail"] = email;
                ShowStatus("Salon profile updated successfully!", true);
                LoadSalonProfile();
            }
            else
            {
                ShowStatus("Could not update salon profile. Please try again.", false);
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
