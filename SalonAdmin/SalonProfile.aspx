<%@ Page Title="Stylio | Manage My Salon" Language="C#" AutoEventWireup="true" CodeBehind="SalonProfile.aspx.cs" Inherits="Stylio_Salon.SalonProfile" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Stylio - My Salon Profile</title>
    <link rel="stylesheet" type="text/css" href="../Styles/Admin.css" />
    <link rel="stylesheet" type="text/css" href="../Styles/SalonAdmin.css?v=2" />
</head>
<body>
    <form id="frmSalonProfile" runat="server">
        <asp:Panel ID="pnlDashboardWrapper" runat="server" CssClass="admin-dashboard-container">

            <%-- Left Sidebar --%>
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
                    <asp:HyperLink ID="lnkNavProfile" runat="server" NavigateUrl="~/SalonAdmin/SalonProfile.aspx" CssClass="admin-nav-item admin-nav-item-active">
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
                <asp:Panel ID="pnlTopbar" runat="server" CssClass="admin-topbar">
                    <asp:Panel ID="pnlTopbarLeft" runat="server" CssClass="salon-topbar-title-wrap">
                        <asp:Label ID="lblTopbarSalonName" runat="server" CssClass="salon-topbar-salon-name" Text="My Salon" />
                        <asp:Label ID="lblTopbarSalonSub" runat="server" CssClass="salon-topbar-subtitle" Text="Manage Salon Details &amp; Storefront Photo" />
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
                    <asp:Label ID="lblPageTitle" runat="server" CssClass="admin-page-title" Text="My Salon Profile" />

                    <asp:Label ID="lblStatusMsg" runat="server" Visible="false" />

                    <asp:Panel ID="pnlPreviewCard" runat="server" CssClass="salon-profile-preview-card">
                        <asp:Image ID="imgCurrentSalon" runat="server" CssClass="salon-profile-preview-img" AlternateText="Salon Photo" />
                        <asp:Panel ID="pnlPreviewMeta" runat="server" CssClass="salon-profile-preview-meta">
                            <asp:Label ID="lblPreviewName" runat="server" CssClass="salon-profile-preview-name" />
                            <asp:Label ID="lblPreviewLocation" runat="server" CssClass="salon-profile-preview-sub" />
                            <asp:Label ID="lblPreviewHours" runat="server" CssClass="salon-profile-preview-sub" />
                        </asp:Panel>
                    </asp:Panel>

                    <asp:Panel ID="pnlFormCard" runat="server" CssClass="salon-form-card">
                        <asp:Panel ID="pnlFormGrid" runat="server" CssClass="salon-form-grid">

                            <asp:Panel ID="pnlG1" runat="server" CssClass="salon-field-group">
                                <asp:Label ID="lblSalonName" runat="server" AssociatedControlID="txtSalonName" CssClass="salon-field-label" Text="Salon Name" />
                                <asp:TextBox ID="txtSalonName" runat="server" CssClass="salon-field-input" />
                            </asp:Panel>

                            <asp:Panel ID="pnlG2" runat="server" CssClass="salon-field-group">
                                <asp:Label ID="lblOwnerName" runat="server" AssociatedControlID="txtOwnerName" CssClass="salon-field-label" Text="Owner Name" />
                                <asp:TextBox ID="txtOwnerName" runat="server" CssClass="salon-field-input" />
                            </asp:Panel>

                            <asp:Panel ID="pnlG3" runat="server" CssClass="salon-field-group">
                                <asp:Label ID="lblPhone" runat="server" AssociatedControlID="txtPhone" CssClass="salon-field-label" Text="Phone Number" />
                                <asp:TextBox ID="txtPhone" runat="server" CssClass="salon-field-input" />
                            </asp:Panel>

                            <asp:Panel ID="pnlG4" runat="server" CssClass="salon-field-group">
                                <asp:Label ID="lblEmail" runat="server" AssociatedControlID="txtEmail" CssClass="salon-field-label" Text="Salon Email" />
                                <asp:TextBox ID="txtEmail" runat="server" CssClass="salon-field-input" TextMode="Email" />
                            </asp:Panel>

                            <asp:Panel ID="pnlG5" runat="server" CssClass="salon-field-group">
                                <asp:Label ID="lblAddress" runat="server" AssociatedControlID="txtAddress" CssClass="salon-field-label" Text="Address / Location" />
                                <asp:TextBox ID="txtAddress" runat="server" CssClass="salon-field-input" />
                            </asp:Panel>

                            <asp:Panel ID="pnlG6" runat="server" CssClass="salon-field-group">
                                <asp:Label ID="lblOpeningHour" runat="server" AssociatedControlID="txtOpeningHour" CssClass="salon-field-label" Text="Opening Hours" />
                                <asp:TextBox ID="txtOpeningHour" runat="server" CssClass="salon-field-input" placeholder="e.g. Mon-Sun: 08:00 AM - 09:00 PM" />
                            </asp:Panel>

                            <asp:Panel ID="pnlG7" runat="server" CssClass="salon-field-group salon-form-full">
                                <asp:Label ID="lblSalonImage" runat="server" AssociatedControlID="fuSalonImage" CssClass="salon-field-label" Text="Update Salon Photo (Optional: .jpg, .png, .webp)" />
                                <asp:FileUpload ID="fuSalonImage" runat="server" CssClass="salon-field-input" />
                            </asp:Panel>

                            <asp:Panel ID="pnlG8" runat="server" CssClass="salon-field-group salon-form-full">
                                <asp:Label ID="lblDesc" runat="server" AssociatedControlID="txtDescription" CssClass="salon-field-label" Text="Salon Description" />
                                <asp:TextBox ID="txtDescription" runat="server" CssClass="salon-field-input" TextMode="MultiLine" Rows="3" />
                            </asp:Panel>

                        </asp:Panel>

                        <asp:Panel ID="pnlActions" runat="server" CssClass="salon-form-actions">
                            <asp:Button ID="btnSaveProfile" runat="server" Text="Save Salon Details" CssClass="salon-btn-primary" OnClick="btnSaveProfile_Click" />
                        </asp:Panel>
                    </asp:Panel>

                </asp:Panel>
            </asp:Panel>

        </asp:Panel>
    </form>
</body>
</html>
