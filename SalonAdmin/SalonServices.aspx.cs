using System;
using System.Collections.Generic;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Stylio_Salon
{
    public partial class SalonServices : Page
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
                BindServices();
            }
        }

        private void BindServices()
        {
            DataTable dt = Db.GetSalonServicesBySalonId(CurrentSalonId);
            string kw = txtSearch.Text.Trim();
            var list = new List<DataRow>();

            foreach (DataRow r in dt.Rows)
            {
                string name = r["ServiceName"].ToString();
                string cat = r["Category"].ToString();
                if (string.IsNullOrEmpty(kw) ||
                    name.IndexOf(kw, StringComparison.OrdinalIgnoreCase) >= 0 ||
                    cat.IndexOf(kw, StringComparison.OrdinalIgnoreCase) >= 0)
                {
                    list.Add(r);
                }
            }

            if (list.Count == 0)
            {
                rptServices.Visible = false;
                pnlNoServices.Visible = true;
            }
            else
            {
                DataTable filtered = dt.Clone();
                foreach (DataRow r in list) filtered.ImportRow(r);
                rptServices.Visible = true;
                pnlNoServices.Visible = false;
                rptServices.DataSource = filtered;
                rptServices.DataBind();
            }
        }

        protected void btnSaveService_Click(object sender, EventArgs e)
        {
            string name = txtServiceName.Text.Trim();
            string cat = ddlCategory.SelectedValue;
            string priceStr = txtPrice.Text.Trim();
            string dur = txtDuration.Text.Trim();
            string icon = ddlIconUrl.SelectedValue;
            string status = ddlStatus.SelectedValue;
            string desc = txtDescription.Text.Trim();

            decimal price;
            if (string.IsNullOrEmpty(name) || !decimal.TryParse(priceStr, out price) || price <= 0)
            {
                ShowStatus("Please enter a valid Service Name and Price.", false);
                return;
            }

            int editId = 0;
            int.TryParse(hfEditServiceId.Value, out editId);

            bool ok;
            if (editId > 0)
            {
                ok = Db.UpdateSalonService(editId, CurrentSalonId, name, cat, price, dur, desc, icon, status);
                ShowStatus(ok ? "Service updated successfully!" : "Unable to update service.", ok);
            }
            else
            {
                ok = Db.AddSalonService(CurrentSalonId, name, cat, price, dur, desc, icon, status);
                ShowStatus(ok ? "Service added to your salon!" : "Unable to add service.", ok);
            }

            if (ok)
            {
                ResetForm();
            }
            BindServices();
        }

        protected void btnCancelEdit_Click(object sender, EventArgs e)
        {
            ResetForm();
        }

        private void ResetForm()
        {
            hfEditServiceId.Value = "0";
            txtServiceName.Text = "";
            txtPrice.Text = "";
            txtDuration.Text = "";
            txtDescription.Text = "";
            ddlCategory.SelectedIndex = 0;
            ddlIconUrl.SelectedIndex = 0;
            ddlStatus.SelectedIndex = 0;
            lblFormHeading.Text = "Add New Service";
            btnSaveService.Text = "Add Service";
            btnCancelEdit.Visible = false;
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            BindServices();
        }

        protected void rptServices_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int serviceId = 0;
            int.TryParse(e.CommandArgument.ToString(), out serviceId);
            if (serviceId <= 0) return;

            if (e.CommandName == "EditService")
            {
                DataRow r = Db.GetServiceByIdForSalon(serviceId, CurrentSalonId);
                if (r != null)
                {
                    hfEditServiceId.Value = serviceId.ToString();
                    txtServiceName.Text = r["ServiceName"].ToString();
                    txtPrice.Text = Convert.ToDecimal(r["Price"]).ToString("0.##");
                    txtDuration.Text = r["Duration"].ToString();
                    txtDescription.Text = r["Description"].ToString();

                    if (ddlCategory.Items.FindByValue(r["Category"].ToString()) != null)
                        ddlCategory.SelectedValue = r["Category"].ToString();
                    if (ddlIconUrl.Items.FindByValue(r["IconUrl"].ToString()) != null)
                        ddlIconUrl.SelectedValue = r["IconUrl"].ToString();
                    if (ddlStatus.Items.FindByValue(r["Status"].ToString()) != null)
                        ddlStatus.SelectedValue = r["Status"].ToString();

                    lblFormHeading.Text = "Edit Service";
                    btnSaveService.Text = "Update Service";
                    btnCancelEdit.Visible = true;
                }
            }
            else if (e.CommandName == "DeleteService")
            {
                bool deleted = Db.DeleteSalonService(serviceId, CurrentSalonId);
                ShowStatus(deleted ? "Service deleted from your salon." : "Could not delete service.", deleted);
                BindServices();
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
