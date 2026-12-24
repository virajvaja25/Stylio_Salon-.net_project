using System;
using System.Collections.Generic;
using System.Data;
using System.Web.UI;

namespace Stylio_Salon
{
    public partial class SalonDashboard : Page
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
                LoadHeaderAndOverview();
                LoadStats();
                BindRecentBookings();
            }
        }

        private void LoadHeaderAndOverview()
        {
            DataRow salon = Db.GetSalonById(CurrentSalonId);
            if (salon != null)
            {
                string salonName = salon["SalonName"].ToString();
                Session["SalonAdminSalonName"] = salonName;
                lblTopbarSalonName.Text = salonName + " — Salon Owner Panel";
                lblOverviewSalonName.Text = salonName;
                lblOverviewAddress.Text = "Location: " + salon["Address"].ToString() + " | Phone: " + salon["PhoneNumber"].ToString();
                lblOverviewHours.Text = "Opening Hours: " + salon["OpeningHour"].ToString();
                imgSalonPreview.ImageUrl = Db.ResolveSalonImage(salon["SalonImage"]);
            }

            lblAdminName.Text = Session["SalonAdminName"] != null ? Session["SalonAdminName"].ToString() : "Owner";
        }

        private void LoadStats()
        {
            DataTable dtServices = Db.GetSalonServicesBySalonId(CurrentSalonId);
            lblStatServicesValue.Text = dtServices.Rows.Count.ToString("N0");

            DataTable dtBookings = Db.GetBookingsBySalonId(CurrentSalonId);
            lblStatBookingsValue.Text = dtBookings.Rows.Count.ToString("N0");

            DataTable dtPayments = Db.GetPaymentsBySalonId(CurrentSalonId);
            decimal revenue = 0;
            foreach (DataRow r in dtPayments.Rows)
            {
                if (r["Status"].ToString().Equals("Completed", StringComparison.OrdinalIgnoreCase))
                {
                    revenue += Convert.ToDecimal(r["Amount"]);
                }
            }
            if (revenue == 0 && dtBookings.Rows.Count > 0)
            {
                foreach (DataRow r in dtBookings.Rows)
                {
                    revenue += Convert.ToDecimal(r["TotalAmount"]);
                }
            }
            lblStatRevenueValue.Text = "\u20B9" + revenue.ToString("N0");

            DataTable dtReviews = Db.GetReviewsBySalonId(CurrentSalonId);
            lblStatReviewsValue.Text = dtReviews.Rows.Count.ToString("N0");
            if (dtReviews.Rows.Count > 0)
            {
                double sum = 0;
                foreach (DataRow r in dtReviews.Rows) sum += Convert.ToDouble(r["Rating"]);
                lblStatReviewsSub.Text = "Avg Rating: " + (sum / dtReviews.Rows.Count).ToString("0.0") + " / 5.0";
            }
        }

        private void BindRecentBookings()
        {
            DataTable dt = Db.GetBookingsBySalonId(CurrentSalonId);
            var list = new List<object>();
            int count = 0;
            foreach (DataRow row in dt.Rows)
            {
                if (count >= 6) break;
                string timeText = "";
                if (row["BookingTime"] != DBNull.Value)
                {
                    TimeSpan ts = (TimeSpan)row["BookingTime"];
                    timeText = DateTime.Today.Add(ts).ToString("hh:mm tt");
                }
                list.Add(new
                {
                    CustomerName = row["CustomerName"].ToString(),
                    Services = row["Services"].ToString(),
                    BookingDate = row["BookingDate"],
                    TimeText = timeText,
                    TotalAmount = row["TotalAmount"],
                    Status = row["Status"].ToString()
                });
                count++;
            }

            if (list.Count == 0)
            {
                rptRecentBookings.Visible = false;
                pnlNoRecent.Visible = true;
            }
            else
            {
                rptRecentBookings.Visible = true;
                pnlNoRecent.Visible = false;
                rptRecentBookings.DataSource = list;
                rptRecentBookings.DataBind();
            }
        }

        protected void btnNavLogout_Click(object sender, EventArgs e)
        {
            Response.Redirect("SalonLogin.aspx?logout=1");
        }
    }
}
