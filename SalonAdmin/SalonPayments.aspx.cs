using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Stylio_Salon
{
    public partial class SalonPayments : Page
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
                BindPayments();
            }
        }

        private void BindPayments()
        {
            DataTable dt = Db.GetPaymentsBySalonId(CurrentSalonId);
            string kw = txtSearch.Text.Trim();
            DataTable filtered = dt.Clone();
            decimal totalRevenue = 0;

            foreach (DataRow r in dt.Rows)
            {
                string txn = r["TransactionId"].ToString();
                string cust = r["CustomerName"].ToString();
                string svc = r["ServiceName"].ToString();

                if (!string.IsNullOrEmpty(kw) &&
                    txn.IndexOf(kw, StringComparison.OrdinalIgnoreCase) < 0 &&
                    cust.IndexOf(kw, StringComparison.OrdinalIgnoreCase) < 0 &&
                    svc.IndexOf(kw, StringComparison.OrdinalIgnoreCase) < 0)
                    continue;

                filtered.ImportRow(r);
                if (r["Status"].ToString().Equals("Completed", StringComparison.OrdinalIgnoreCase))
                    totalRevenue += Convert.ToDecimal(r["Amount"]);
            }

            lblTotalBanner.Text = "Total Revenue: \u20B9" + totalRevenue.ToString("N0");

            if (filtered.Rows.Count == 0)
            {
                rptPayments.Visible = false;
                pnlNoPayments.Visible = true;
            }
            else
            {
                rptPayments.Visible = true;
                pnlNoPayments.Visible = false;
                rptPayments.DataSource = filtered;
                rptPayments.DataBind();
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            BindPayments();
        }

        protected void rptPayments_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "MarkCompleted")
            {
                int paymentId = 0;
                int.TryParse(e.CommandArgument.ToString(), out paymentId);
                if (paymentId > 0)
                {
                    bool ok = Db.UpdatePaymentStatusForSalon(paymentId, CurrentSalonId, "Completed");
                    lblStatusMsg.Text = ok ? "Payment marked as Completed." : "Could not update payment.";
                    lblStatusMsg.CssClass = ok ? "salon-alert-success" : "salon-alert-error";
                    lblStatusMsg.Visible = true;
                    BindPayments();
                }
            }
        }

        protected void btnNavLogout_Click(object sender, EventArgs e)
        {
            Response.Redirect("SalonLogin.aspx?logout=1");
        }
    }
}
