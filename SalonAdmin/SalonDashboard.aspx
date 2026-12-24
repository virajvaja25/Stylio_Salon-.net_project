<%@ Page Title="Stylio | Salon Owner Dashboard" Language="C#" AutoEventWireup="true" CodeBehind="SalonDashboard.aspx.cs" Inherits="Stylio_Salon.SalonDashboard" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Stylio - Salon Owner Dashboard</title>
    <link rel="stylesheet" type="text/css" href="../Styles/Admin.css" />
    <link rel="stylesheet" type="text/css" href="../Styles/SalonAdmin.css?v=2" />
</head>
<body>
    <form id="frmSalonDashboard" runat="server">
        <asp:Panel ID="pnlDashboardWrapper" runat="server" CssClass="admin-dashboard-container">

            <%-- Left Sidebar --%>
            <asp:Panel ID="pnlSidebar" runat="server" CssClass="admin-sidebar">

                <asp:Panel ID="pnlSidebarLogoBox" runat="server" CssClass="admin-sidebar-logo-box">
                    <asp:Image ID="imgSidebarLogo" runat="server" ImageUrl="~/Images/admin_logo.png" AlternateText="Stylio Salon Panel" CssClass="admin-logo-img" />
                    <asp:Label ID="lblSidebarBadge" runat="server" CssClass="salon-admin-badge" Text="SALON OWNER PANEL" />
                </asp:Panel>

                <asp:Panel ID="pnlSidebarNav" runat="server" CssClass="admin-sidebar-nav">
                    <asp:HyperLink ID="lnkNavDashboard" runat="server" NavigateUrl="~/SalonAdmin/SalonDashboard.aspx" CssClass="admin-nav-item admin-nav-item-active">
                        <asp:Image ID="imgNavDashboard" runat="server" ImageUrl="~/Images/admin_icons/dashboard.svg" CssClass="admin-nav-svg-icon" AlternateText="Dashboard" />
                        <asp:Label ID="lblTextDashboard" runat="server" CssClass="admin-nav-text" Text="Dashboard" />
                    </asp:HyperLink>

                    <asp:HyperLink ID="lnkNavProfile" runat="server" NavigateUrl="~/SalonAdmin/SalonProfile.aspx" CssClass="admin-nav-item">
                        <asp:Image ID="imgNavProfile" runat="server" ImageUrl="~/Images/admin_icons/salons.svg" CssClass="admin-nav-svg-icon" AlternateText="My Salon" />
                        <asp:Label ID="lblTextProfile" runat="server" CssClass="admin-nav-text" Text="My Salon" />
                    </asp:HyperLink>

                    <asp:HyperLink ID="lnkNavServices" runat="server" NavigateUrl="~/SalonAdmin/SalonServices.aspx" CssClass="admin-nav-item">
                        <asp:Image ID="imgNavServices" runat="server" ImageUrl="~/Images/admin_icons/services.svg" CssClass="admin-nav-svg-icon" AlternateText="Services" />
                        <asp:Label ID="lblTextServices" runat="server" CssClass="admin-nav-text" Text="Services" />
                    </asp:HyperLink>

                    <asp:HyperLink ID="lnkNavBookings" runat="server" NavigateUrl="~/SalonAdmin/SalonBookings.aspx" CssClass="admin-nav-item">
                        <asp:Image ID="imgNavBookings" runat="server" ImageUrl="~/Images/admin_icons/bookings.svg" CssClass="admin-nav-svg-icon" AlternateText="Bookings" />
                        <asp:Label ID="lblTextBookings" runat="server" CssClass="admin-nav-text" Text="Bookings" />
                    </asp:HyperLink>

                    <asp:HyperLink ID="lnkNavReviews" runat="server" NavigateUrl="~/SalonAdmin/SalonReviews.aspx" CssClass="admin-nav-item">
                        <asp:Image ID="imgNavReviews" runat="server" ImageUrl="~/Images/admin_icons/reviews.svg" CssClass="admin-nav-svg-icon" AlternateText="Reviews" />
                        <asp:Label ID="lblTextReviews" runat="server" CssClass="admin-nav-text" Text="Reviews" />
                    </asp:HyperLink>

                    <asp:HyperLink ID="lnkNavPayments" runat="server" NavigateUrl="~/SalonAdmin/SalonPayments.aspx" CssClass="admin-nav-item">
                        <asp:Image ID="imgNavPayments" runat="server" ImageUrl="~/Images/admin_icons/payments.svg" CssClass="admin-nav-svg-icon" AlternateText="Payments" />
                        <asp:Label ID="lblTextPayments" runat="server" CssClass="admin-nav-text" Text="Payments" />
                    </asp:HyperLink>

                    <asp:HyperLink ID="lnkNavSettings" runat="server" NavigateUrl="~/SalonAdmin/SalonSettings.aspx" CssClass="admin-nav-item">
                        <asp:Image ID="imgNavSettings" runat="server" ImageUrl="~/Images/admin_icons/settings.svg" CssClass="admin-nav-svg-icon" AlternateText="Settings" />
                        <asp:Label ID="lblTextSettings" runat="server" CssClass="admin-nav-text" Text="Settings" />
                    </asp:HyperLink>
                </asp:Panel>

                <asp:Panel ID="pnlSidebarBottom" runat="server" CssClass="admin-sidebar-bottom">
                    <asp:LinkButton ID="btnNavLogout" runat="server" CssClass="admin-logout-btn" OnClick="btnNavLogout_Click">
                        <asp:Image ID="imgNavLogout" runat="server" ImageUrl="~/Images/admin_icons/logout.svg" CssClass="admin-nav-svg-icon" AlternateText="Logout" />
                        <asp:Label ID="lblTextLogout" runat="server" CssClass="admin-nav-text" Text="Logout" />
                    </asp:LinkButton>
                </asp:Panel>

            </asp:Panel>

            <%-- Main Area --%>
            <asp:Panel ID="pnlMainArea" runat="server" CssClass="admin-main-area">

                <%-- Topbar --%>
                <asp:Panel ID="pnlTopbar" runat="server" CssClass="admin-topbar">
                    <asp:Panel ID="pnlTopbarLeft" runat="server" CssClass="salon-topbar-title-wrap">
                        <asp:Label ID="lblTopbarSalonName" runat="server" CssClass="salon-topbar-salon-name" Text="My Salon" />
                        <asp:Label ID="lblTopbarSalonSub" runat="server" CssClass="salon-topbar-subtitle" Text="Single-Salon Owner Workspace" />
                    </asp:Panel>

                    <asp:Panel ID="pnlProfileWidget" runat="server" CssClass="admin-profile-widget">
                        <asp:Panel ID="pnlAvatarCircle" runat="server" CssClass="admin-avatar-circle">
                            <asp:Image ID="imgAdminAvatar" runat="server" ImageUrl="~/Images/admin_icons/admin_avatar.svg" CssClass="admin-avatar-img" AlternateText="Salon Owner" />
                        </asp:Panel>
                        <asp:Panel ID="pnlProfileInfo" runat="server" CssClass="admin-profile-info">
                            <asp:Label ID="lblAdminRole" runat="server" CssClass="admin-profile-role" Text="Salon Owner" />
                            <asp:Label ID="lblAdminName" runat="server" CssClass="admin-profile-name" Text="Owner" />
                        </asp:Panel>
                    </asp:Panel>
                </asp:Panel>

                <%-- Content Area --%>
                <asp:Panel ID="pnlContentArea" runat="server" CssClass="admin-content-area">

                    <asp:Label ID="lblPageTitle" runat="server" CssClass="admin-page-title" Text="Salon Dashboard" />

                    <%-- Salon Overview Strip --%>
                    <asp:Panel ID="pnlSalonOverview" runat="server" CssClass="salon-profile-preview-card">
                        <asp:Image ID="imgSalonPreview" runat="server" CssClass="salon-profile-preview-img" AlternateText="Salon Photo" />
                        <asp:Panel ID="pnlSalonOverviewText" runat="server" CssClass="salon-profile-preview-meta">
                            <asp:Label ID="lblOverviewSalonName" runat="server" CssClass="salon-profile-preview-name" />
                            <asp:Label ID="lblOverviewAddress" runat="server" CssClass="salon-profile-preview-sub" />
                            <asp:Label ID="lblOverviewHours" runat="server" CssClass="salon-profile-preview-sub" />
                        </asp:Panel>
                    </asp:Panel>

                    <%-- Stats Grid --%>
                    <asp:Panel ID="pnlStatsGrid" runat="server" CssClass="admin-stats-grid">
                        <asp:Panel ID="pnlStatServices" runat="server" CssClass="admin-stat-card">
                            <asp:Label ID="lblStatServicesTitle" runat="server" CssClass="admin-stat-label" Text="My Services" />
                            <asp:Label ID="lblStatServicesValue" runat="server" CssClass="admin-stat-value" Text="0" />
                            <asp:Label ID="lblStatServicesSub" runat="server" CssClass="admin-stat-change" Text="Active offerings in your salon" />
                        </asp:Panel>

                        <asp:Panel ID="pnlStatBookings" runat="server" CssClass="admin-stat-card">
                            <asp:Label ID="lblStatBookingsTitle" runat="server" CssClass="admin-stat-label" Text="Salon Bookings" />
                            <asp:Label ID="lblStatBookingsValue" runat="server" CssClass="admin-stat-value" Text="0" />
                            <asp:Label ID="lblStatBookingsSub" runat="server" CssClass="admin-stat-change" Text="Total appointments booked" />
                        </asp:Panel>

                        <asp:Panel ID="pnlStatRevenue" runat="server" CssClass="admin-stat-card">
                            <asp:Label ID="lblStatRevenueTitle" runat="server" CssClass="admin-stat-label" Text="Salon Revenue" />
                            <asp:Label ID="lblStatRevenueValue" runat="server" CssClass="admin-stat-value" Text="&#8377;0" />
                            <asp:Label ID="lblStatRevenueSub" runat="server" CssClass="admin-stat-change" Text="Total earnings for your salon" />
                        </asp:Panel>

                        <asp:Panel ID="pnlStatReviews" runat="server" CssClass="admin-stat-card">
                            <asp:Label ID="lblStatReviewsTitle" runat="server" CssClass="admin-stat-label" Text="Customer Reviews" />
                            <asp:Label ID="lblStatReviewsValue" runat="server" CssClass="admin-stat-value" Text="0" />
                            <asp:Label ID="lblStatReviewsSub" runat="server" CssClass="admin-stat-change" Text="Ratings &amp; feedback" />
                        </asp:Panel>
                    </asp:Panel>

                    <%-- Recent Bookings for This Salon --%>
                    <asp:Panel ID="pnlRecentBookingsCard" runat="server" CssClass="admin-table-card" Style="margin-top: 24px;">
                        <asp:Panel ID="pnlRecentHeader" runat="server" CssClass="admin-table-card-header">
                            <asp:Label ID="lblRecentTitle" runat="server" CssClass="admin-table-card-title" Text="Recent Salon Bookings" />
                            <asp:HyperLink ID="lnkViewAllBookings" runat="server" NavigateUrl="~/SalonAdmin/SalonBookings.aspx" CssClass="link-accent" Text="View All Bookings →" />
                        </asp:Panel>

                        <asp:Panel ID="pnlTableWrap" runat="server" CssClass="admin-table-responsive">
                            <asp:Repeater ID="rptRecentBookings" runat="server">
                                <HeaderTemplate>
                                    <table class="admin-table">
                                        <thead>
                                            <tr>
                                                <th>Customer</th>
                                                <th>Services</th>
                                                <th>Date</th>
                                                <th>Time</th>
                                                <th>Amount</th>
                                                <th>Status</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                </HeaderTemplate>
                                <ItemTemplate>
                                    <tr>
                                        <td><asp:Label ID="lblCust" runat="server" Text='<%# Server.HtmlEncode(Eval("CustomerName").ToString()) %>' /></td>
                                        <td><asp:Label ID="lblSvcs" runat="server" Text='<%# Server.HtmlEncode(Eval("Services").ToString()) %>' /></td>
                                        <td><asp:Label ID="lblDate" runat="server" Text='<%# Convert.ToDateTime(Eval("BookingDate")).ToString("dd MMM yyyy") %>' /></td>
                                        <td><asp:Label ID="lblTime" runat="server" Text='<%# Eval("TimeText") %>' /></td>
                                        <td><asp:Label ID="lblAmt" runat="server" Text='<%# "&#8377;" + Convert.ToDecimal(Eval("TotalAmount")).ToString("N0") %>' /></td>
                                        <td>
                                            <asp:Label ID="lblStatus" runat="server"
                                                CssClass='<%# Eval("Status").ToString() == "Upcoming" ? "admin-status-badge admin-status-active" : "admin-status-badge admin-status-completed" %>'
                                                Text='<%# Eval("Status") %>' />
                                        </td>
                                    </tr>
                                </ItemTemplate>
                                <FooterTemplate>
                                        </tbody>
                                    </table>
                                </FooterTemplate>
                            </asp:Repeater>

                            <asp:Panel ID="pnlNoRecent" runat="server" Visible="false" Style="padding: 24px; text-align: center; color: #7c6b5a;">
                                <asp:Label ID="lblNoRecent" runat="server" Text="No bookings found for your salon yet." />
                            </asp:Panel>
                        </asp:Panel>
                    </asp:Panel>

                </asp:Panel>
            </asp:Panel>

        </asp:Panel>
    </form>
</body>
</html>
