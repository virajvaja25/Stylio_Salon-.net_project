using System;
using System.Collections.Generic;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Stylio_Salon
{
    public partial class SalonBookings : Page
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
                BindBookings();
            }
        }

        private void BindBookings()
        {
            DataTable dt = Db.GetBookingsBySalonId(CurrentSalonId);
            string kw = txtSearch.Text.Trim();
            string statusFilter = ddlStatusFilter.SelectedValue;

            var list = new List<object>();
            foreach (DataRow r in dt.Rows)
            {
                string cust = r["CustomerName"].ToString();
                string svcs = r["Services"].ToString();
                string status = r["Status"].ToString();

                if (!string.IsNullOrEmpty(statusFilter) && !status.Equals(statusFilter, StringComparison.OrdinalIgnoreCase))
                    continue;

                if (!string.IsNullOrEmpty(kw) &&
                    cust.IndexOf(kw, StringComparison.OrdinalIgnoreCase) < 0 &&
                    svcs.IndexOf(kw, StringComparison.OrdinalIgnoreCase) < 0)
                    continue;

                string timeText = "";
                if (r["BookingTime"] != DBNull.Value)
                {
                    TimeSpan ts = (TimeSpan)r["BookingTime"];
                    timeText = DateTime.Today.Add(ts).ToString("hh:mm tt");
                }

                list.Add(new
                {
                    BookingId = Convert.ToInt32(r["BookingId"]),
                    CustomerName = cust,
                    CustomerPhone = r["CustomerPhone"].ToString(),
                    Services = svcs,
                    DateText = Convert.ToDateTime(r["BookingDate"]).ToString("dd MMM yyyy"),
                    TimeText = timeText,
                    TotalAmount = r["TotalAmount"],
                    Status = status
                });
            }

            if (list.Count == 0)
            {
                rptBookings.Visible = false;
                pnlNoBookings.Visible = true;
            }
            else
            {
                rptBookings.Visible = true;
                pnlNoBookings.Visible = false;
                rptBookings.DataSource = list;
                rptBookings.DataBind();
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            BindBookings();
        }

        protected void ddlStatusFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            BindBookings();
        }

        protected void rptBookings_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "CancelBooking")
            {
                int bookingId = 0;
                int.TryParse(e.CommandArgument.ToString(), out bookingId);
                if (bookingId > 0)
                {
                    bool deleted = Db.DeleteBookingForSalon(bookingId, CurrentSalonId);
                    lblStatusMsg.Text = deleted ? "Booking cancelled and removed." : "Could not cancel booking.";
                    lblStatusMsg.CssClass = deleted ? "salon-alert-success" : "salon-alert-error";
                    lblStatusMsg.Visible = true;
                    BindBookings();
                }
            }
        }

        protected void btnNavLogout_Click(object sender, EventArgs e)
        {
            Response.Redirect("SalonLogin.aspx?logout=1");
        }
    }
}
