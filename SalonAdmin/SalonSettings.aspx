<%@ Page Title="Stylio | Salon Settings" Language="C#" AutoEventWireup="true" CodeBehind="SalonSettings.aspx.cs" Inherits="Stylio_Salon.SalonSettings" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Stylio - Salon Settings</title>
    <link rel="stylesheet" type="text/css" href="../Styles/Admin.css" />
    <link rel="stylesheet" type="text/css" href="../Styles/SalonAdmin.css?v=2" />
</head>
<body>
    <form id="frmSalonSettings" runat="server">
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
                    <asp:HyperLink ID="lnkNavSettings" runat="server" NavigateUrl="~/SalonAdmin/SalonSettings.aspx" CssClass="admin-nav-item admin-nav-item-active">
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
                        <asp:Label ID="lblTopbarSalonSub" runat="server" CssClass="salon-topbar-subtitle" Text="Salon Owner Account &amp; Password Settings" />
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
                    <asp:Label ID="lblPageTitle" runat="server" CssClass="admin-page-title" Text="Account Settings" />
                    <asp:Label ID="lblStatusMsg" runat="server" Visible="false" />

                    <asp:Panel ID="pnlPasswordCard" runat="server" CssClass="salon-form-card">
                        <asp:Label ID="lblPwdTitle" runat="server" CssClass="admin-table-card-title" Text="Change Salon Owner Password" Style="display:block; margin-bottom:16px;" />

                        <asp:Panel ID="pnlGrid" runat="server" CssClass="salon-form-grid">
                            <asp:Panel ID="pnlEmailView" runat="server" CssClass="salon-field-group salon-form-full">
                                <asp:Label ID="lblLoginEmailTitle" runat="server" CssClass="salon-field-label" Text="Logged-in Salon Email" />
                                <asp:TextBox ID="txtLoginEmail" runat="server" CssClass="salon-field-input" ReadOnly="true" />
                            </asp:Panel>

                            <asp:Panel ID="pnlCur" runat="server" CssClass="salon-field-group">
                                <asp:Label ID="lblCurPwd" runat="server" AssociatedControlID="txtCurrentPassword" CssClass="salon-field-label" Text="Current Password" />
                                <asp:TextBox ID="txtCurrentPassword" runat="server" CssClass="salon-field-input" TextMode="Password" />
                            </asp:Panel>

                            <asp:Panel ID="pnlNew" runat="server" CssClass="salon-field-group">
                                <asp:Label ID="lblNewPwd" runat="server" AssociatedControlID="txtNewPassword" CssClass="salon-field-label" Text="New Password" />
                                <asp:TextBox ID="txtNewPassword" runat="server" CssClass="salon-field-input" TextMode="Password" />
                            </asp:Panel>

                            <asp:Panel ID="pnlConfirm" runat="server" CssClass="salon-field-group">
                                <asp:Label ID="lblConfirmPwd" runat="server" AssociatedControlID="txtConfirmPassword" CssClass="salon-field-label" Text="Confirm New Password" />
                                <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="salon-field-input" TextMode="Password" />
                            </asp:Panel>
                        </asp:Panel>

                        <asp:Panel ID="pnlActions" runat="server" CssClass="salon-form-actions">
                            <asp:Button ID="btnChangePassword" runat="server" Text="Update Password" CssClass="salon-btn-primary" OnClick="btnChangePassword_Click" />
                        </asp:Panel>
                    </asp:Panel>

                </asp:Panel>
            </asp:Panel>

        </asp:Panel>
    </form>
</body>
</html>
