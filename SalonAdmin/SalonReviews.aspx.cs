using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Stylio_Salon
{
    public partial class SalonReviews : Page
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
                BindReviews();
            }
        }

        private void BindReviews()
        {
            DataTable dt = Db.GetReviewsBySalonId(CurrentSalonId);
            string kw = txtSearch.Text.Trim();
            DataTable filtered = dt.Clone();

            foreach (DataRow r in dt.Rows)
            {
                string cust = r["CustomerName"].ToString();
                string cmt = r["Comment"].ToString();
                if (!string.IsNullOrEmpty(kw) &&
                    cust.IndexOf(kw, StringComparison.OrdinalIgnoreCase) < 0 &&
                    cmt.IndexOf(kw, StringComparison.OrdinalIgnoreCase) < 0)
                    continue;
                filtered.ImportRow(r);
            }

            if (filtered.Rows.Count == 0)
            {
                rptReviews.Visible = false;
                pnlNoReviews.Visible = true;
            }
            else
            {
                rptReviews.Visible = true;
                pnlNoReviews.Visible = false;
                rptReviews.DataSource = filtered;
                rptReviews.DataBind();
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            BindReviews();
        }

        protected void rptReviews_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "ToggleReview")
            {
                string[] parts = e.CommandArgument.ToString().Split('|');
                int reviewId = 0;
                if (parts.Length == 2 && int.TryParse(parts[0], out reviewId))
                {
                    string nextStatus = parts[1] == "Approved" ? "Hidden" : "Approved";
                    bool ok = Db.UpdateReviewStatusForSalon(reviewId, CurrentSalonId, nextStatus);
                    lblStatusMsg.Text = ok ? "Review status updated to " + nextStatus + "." : "Could not update review.";
                    lblStatusMsg.CssClass = ok ? "salon-alert-success" : "salon-alert-error";
                    lblStatusMsg.Visible = true;
                    BindReviews();
                }
            }
            else if (e.CommandName == "DeleteReview")
            {
                int reviewId = 0;
                int.TryParse(e.CommandArgument.ToString(), out reviewId);
                if (reviewId > 0)
                {
                    bool ok = Db.DeleteReviewForSalon(reviewId, CurrentSalonId);
                    lblStatusMsg.Text = ok ? "Review deleted." : "Could not delete review.";
                    lblStatusMsg.CssClass = ok ? "salon-alert-success" : "salon-alert-error";
                    lblStatusMsg.Visible = true;
                    BindReviews();
                }
            }
        }

        protected void btnNavLogout_Click(object sender, EventArgs e)
        {
            Response.Redirect("SalonLogin.aspx?logout=1");
        }
    }
}
