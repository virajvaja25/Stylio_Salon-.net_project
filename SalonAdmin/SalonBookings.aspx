<%@ Page Title="Stylio | Salon Bookings" Language="C#" AutoEventWireup="true" CodeBehind="SalonBookings.aspx.cs" Inherits="Stylio_Salon.SalonBookings" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Stylio - Salon Bookings</title>
    <link rel="stylesheet" type="text/css" href="../Styles/Admin.css" />
    <link rel="stylesheet" type="text/css" href="../Styles/SalonAdmin.css?v=2" />
</head>
<body>
    <form id="frmSalonBookings" runat="server">
        <asp:Panel ID="pnlDashboardWrapper" runat="server" CssClass="admin-dashboard-container">

            <asp:Panel ID="pnlSidebar" runat="server" CssClass="admin-sidebar">
                <asp:Panel ID="pnlSidebarLogoBox" runat="server" CssClass="admin-sidebar-logo-box">
                    <asp:Image ID="imgSidebarLogo" runat="server" ImageUrl="~/Images/admin_logo.png" AlternateText="Stylio Salon Panel" CssClass="admin-logo-img" />
                    <asp:Label ID="lblSidebarBadge" runat="server" CssClass="salon-admin-badge" Text="SALON OWNER PANEL" />
                </asp:Panel>

                <asp:Panel ID="pnlSidebarNav" runat="server" CssClass="admin-sidebar-nav">
                    <asp:HyperLink ID="lnkNavDashboard" runat="server" NavigateUrl="~/SalonAdmin/SalonDashboard.aspx" CssClass="admin-nav-item">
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
                    <asp:HyperLink ID="lnkNavBookings" runat="server" NavigateUrl="~/SalonAdmin/SalonBookings.aspx" CssClass="admin-nav-item admin-nav-item-active">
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

            <asp:Panel ID="pnlMainArea" runat="server" CssClass="admin-main-area">
                <asp:Panel ID="pnlTopbar" runat="server" CssClass="admin-topbar">
                    <asp:Panel ID="pnlTopbarLeft" runat="server" CssClass="salon-topbar-title-wrap">
                        <asp:Label ID="lblTopbarSalonName" runat="server" CssClass="salon-topbar-salon-name" Text="My Salon" />
                        <asp:Label ID="lblTopbarSalonSub" runat="server" CssClass="salon-topbar-subtitle" Text="Manage Appointments for Your Salon" />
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

                <asp:Panel ID="pnlContentArea" runat="server" CssClass="admin-content-area">
                    <asp:Label ID="lblPageTitle" runat="server" CssClass="admin-page-title" Text="Salon Bookings" />
                    <asp:Label ID="lblStatusMsg" runat="server" Visible="false" />

                    <asp:Panel ID="pnlBookingsCard" runat="server" CssClass="admin-table-card">
                        <asp:Panel ID="pnlTableHeader" runat="server" CssClass="admin-table-card-header">
                            <asp:Label ID="lblTableTitle" runat="server" CssClass="admin-table-card-title" Text="Appointments" />
                            <asp:Panel ID="pnlFilterBar" runat="server" Style="display:flex; gap:8px; align-items:center;">
                                <asp:DropDownList ID="ddlStatusFilter" runat="server" CssClass="salon-field-input" AutoPostBack="true" OnSelectedIndexChanged="ddlStatusFilter_SelectedIndexChanged" Style="width:140px; padding:7px 10px;">
                                    <asp:ListItem Text="All Status" Value="" />
                                    <asp:ListItem Text="Upcoming" Value="Upcoming" />
                                    <asp:ListItem Text="Completed" Value="Completed" />
                                </asp:DropDownList>
                                <asp:TextBox ID="txtSearch" runat="server" CssClass="salon-field-input" placeholder="Search customer or service..." Style="width:220px; padding:7px 12px;" />
                                <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="salon-btn-secondary" OnClick="btnSearch_Click" Style="padding:7px 14px;" />
                            </asp:Panel>
                        </asp:Panel>

                        <asp:Panel ID="pnlTableWrap" runat="server" CssClass="admin-table-responsive">
                            <asp:Repeater ID="rptBookings" runat="server" OnItemCommand="rptBookings_ItemCommand">
                                <HeaderTemplate>
                                    <table class="admin-table">
                                        <thead>
                                            <tr>
                                                <th>ID</th>
                                                <th>Customer</th>
                                                <th>Phone</th>
                                                <th>Services</th>
                                                <th>Date</th>
                                                <th>Time</th>
                                                <th>Amount</th>
                                                <th>Status</th>
                                                <th>Action</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                </HeaderTemplate>
                                <ItemTemplate>
                                    <tr>
                                        <td><asp:Label ID="lblId" runat="server" Text='<%# "#" + Eval("BookingId") %>' /></td>
                                        <td><asp:Label ID="lblCust" runat="server" Text='<%# Server.HtmlEncode(Eval("CustomerName").ToString()) %>' /></td>
                                        <td><asp:Label ID="lblPhone" runat="server" Text='<%# Server.HtmlEncode(Eval("CustomerPhone").ToString()) %>' /></td>
                                        <td><asp:Label ID="lblSvcs" runat="server" Text='<%# Server.HtmlEncode(Eval("Services").ToString()) %>' /></td>
                                        <td><asp:Label ID="lblDate" runat="server" Text='<%# Eval("DateText") %>' /></td>
                                        <td><asp:Label ID="lblTime" runat="server" Text='<%# Eval("TimeText") %>' /></td>
                                        <td><asp:Label ID="lblAmt" runat="server" Text='<%# "&#8377;" + Convert.ToDecimal(Eval("TotalAmount")).ToString("N0") %>' /></td>
                                        <td>
                                            <asp:Label ID="lblStat" runat="server"
                                                CssClass='<%# Eval("Status").ToString() == "Upcoming" ? "admin-status-badge admin-status-active" : "admin-status-badge admin-status-completed" %>'
                                                Text='<%# Eval("Status") %>' />
                                        </td>
                                        <td>
                                            <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="salon-action-btn-danger"
                                                CommandName="CancelBooking" CommandArgument='<%# Eval("BookingId") %>'
                                                OnClientClick="return confirm('Cancel and remove this booking?');" />
                                        </td>
                                    </tr>
                                </ItemTemplate>
                                <FooterTemplate>
                                        </tbody>
                                    </table>
                                </FooterTemplate>
                            </asp:Repeater>

                            <asp:Panel ID="pnlNoBookings" runat="server" Visible="false" Style="padding: 24px; text-align: center; color: #7c6b5a;">
                                <asp:Label ID="lblNoBookings" runat="server" Text="No bookings found for your salon." />
                            </asp:Panel>
                        </asp:Panel>
                    </asp:Panel>
                </asp:Panel>
            </asp:Panel>

        </asp:Panel>
    </form>
</body>
</html>
