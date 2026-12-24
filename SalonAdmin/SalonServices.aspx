<%@ Page Title="Stylio | Manage Salon Services" Language="C#" AutoEventWireup="true" CodeBehind="SalonServices.aspx.cs" Inherits="Stylio_Salon.SalonServices" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Stylio - Salon Services</title>
    <link rel="stylesheet" type="text/css" href="../Styles/Admin.css" />
    <link rel="stylesheet" type="text/css" href="../Styles/SalonAdmin.css?v=2" />
</head>
<body>
    <form id="frmSalonServices" runat="server">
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
                    <asp:HyperLink ID="lnkNavProfile" runat="server" NavigateUrl="~/SalonAdmin/SalonProfile.aspx" CssClass="admin-nav-item">
                        <asp:Image ID="imgNavProfile" runat="server" ImageUrl="~/Images/admin_icons/salons.svg" CssClass="admin-nav-svg-icon" AlternateText="My Salon" />
                        <asp:Label ID="lblTextProfile" runat="server" CssClass="admin-nav-text" Text="My Salon" />
                    </asp:HyperLink>
                    <asp:HyperLink ID="lnkNavServices" runat="server" NavigateUrl="~/SalonAdmin/SalonServices.aspx" CssClass="admin-nav-item admin-nav-item-active">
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
                        <asp:Label ID="lblTopbarSalonSub" runat="server" CssClass="salon-topbar-subtitle" Text="Manage Services Offered by Your Salon" />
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
                    <asp:Label ID="lblPageTitle" runat="server" CssClass="admin-page-title" Text="Salon Services" />

                    <asp:Label ID="lblStatusMsg" runat="server" Visible="false" />
                    <asp:HiddenField ID="hfEditServiceId" runat="server" Value="0" />

                    <%-- Add / Edit Service Card --%>
                    <asp:Panel ID="pnlServiceFormCard" runat="server" CssClass="salon-form-card">
                        <asp:Label ID="lblFormHeading" runat="server" CssClass="admin-table-card-title" Text="Add New Service" Style="display:block; margin-bottom:16px;" />

                        <asp:Panel ID="pnlServiceGrid" runat="server" CssClass="salon-form-grid">
                            <asp:Panel ID="pnlS1" runat="server" CssClass="salon-field-group">
                                <asp:Label ID="lblSvcName" runat="server" AssociatedControlID="txtServiceName" CssClass="salon-field-label" Text="Service Name" />
                                <asp:TextBox ID="txtServiceName" runat="server" CssClass="salon-field-input" placeholder="e.g. Hair Cut" />
                            </asp:Panel>

                            <asp:Panel ID="pnlS2" runat="server" CssClass="salon-field-group">
                                <asp:Label ID="lblSvcCat" runat="server" AssociatedControlID="ddlCategory" CssClass="salon-field-label" Text="Category" />
                                <asp:DropDownList ID="ddlCategory" runat="server" CssClass="salon-field-input">
                                    <asp:ListItem Text="Hair" Value="Hair" />
                                    <asp:ListItem Text="Beard" Value="Beard" />
                                    <asp:ListItem Text="Color" Value="Color" />
                                    <asp:ListItem Text="Skin" Value="Skin" />
                                    <asp:ListItem Text="Spa" Value="Spa" />
                                </asp:DropDownList>
                            </asp:Panel>

                            <asp:Panel ID="pnlS3" runat="server" CssClass="salon-field-group">
                                <asp:Label ID="lblSvcPrice" runat="server" AssociatedControlID="txtPrice" CssClass="salon-field-label" Text="Price (&#8377;)" />
                                <asp:TextBox ID="txtPrice" runat="server" CssClass="salon-field-input" placeholder="e.g. 299" />
                            </asp:Panel>

                            <asp:Panel ID="pnlS4" runat="server" CssClass="salon-field-group">
                                <asp:Label ID="lblSvcDur" runat="server" AssociatedControlID="txtDuration" CssClass="salon-field-label" Text="Duration" />
                                <asp:TextBox ID="txtDuration" runat="server" CssClass="salon-field-input" placeholder="e.g. 30 Min" />
                            </asp:Panel>

                            <asp:Panel ID="pnlS5" runat="server" CssClass="salon-field-group">
                                <asp:Label ID="lblSvcIcon" runat="server" AssociatedControlID="ddlIconUrl" CssClass="salon-field-label" Text="Service Icon" />
                                <asp:DropDownList ID="ddlIconUrl" runat="server" CssClass="salon-field-input">
                                    <asp:ListItem Text="Hair Cut Icon" Value="~/Images/service_icons/icon_luxurycut.svg" />
                                    <asp:ListItem Text="Beard Styling Icon" Value="~/Images/service_icons/icon_beardstyling.svg" />
                                    <asp:ListItem Text="Hair Color Icon" Value="~/Images/service_icons/icon_globalcolor.svg" />
                                    <asp:ListItem Text="Facial Icon" Value="~/Images/service_icons/icon_deepfacial.svg" />
                                    <asp:ListItem Text="Hair Spa Icon" Value="~/Images/service_icons/icon_hairspa.svg" />
                                    <asp:ListItem Text="D-Tan Icon" Value="~/Images/service_icons/icon_dtan.svg" />
                                </asp:DropDownList>
                            </asp:Panel>

                            <asp:Panel ID="pnlS6" runat="server" CssClass="salon-field-group">
                                <asp:Label ID="lblSvcStatus" runat="server" AssociatedControlID="ddlStatus" CssClass="salon-field-label" Text="Status" />
                                <asp:DropDownList ID="ddlStatus" runat="server" CssClass="salon-field-input">
                                    <asp:ListItem Text="Active" Value="Active" />
                                    <asp:ListItem Text="Inactive" Value="Inactive" />
                                </asp:DropDownList>
                            </asp:Panel>

                            <asp:Panel ID="pnlS7" runat="server" CssClass="salon-field-group salon-form-full">
                                <asp:Label ID="lblSvcDesc" runat="server" AssociatedControlID="txtDescription" CssClass="salon-field-label" Text="Description" />
                                <asp:TextBox ID="txtDescription" runat="server" CssClass="salon-field-input" TextMode="MultiLine" Rows="2" placeholder="Describe the service..." />
                            </asp:Panel>
                        </asp:Panel>

                        <asp:Panel ID="pnlFormActions" runat="server" CssClass="salon-form-actions">
                            <asp:Button ID="btnSaveService" runat="server" Text="Add Service" CssClass="salon-btn-primary" OnClick="btnSaveService_Click" />
                            <asp:Button ID="btnCancelEdit" runat="server" Text="Cancel Edit" CssClass="salon-btn-secondary" Visible="false" OnClick="btnCancelEdit_Click" />
                        </asp:Panel>
                    </asp:Panel>

                    <%-- Services Table Card --%>
                    <asp:Panel ID="pnlServicesTableCard" runat="server" CssClass="admin-table-card">
                        <asp:Panel ID="pnlTableHeader" runat="server" CssClass="admin-table-card-header">
                            <asp:Label ID="lblListTitle" runat="server" CssClass="admin-table-card-title" Text="Your Salon Services" />
                            <asp:Panel ID="pnlSearchBox" runat="server" Style="display:flex; gap:8px; align-items:center;">
                                <asp:TextBox ID="txtSearch" runat="server" CssClass="salon-field-input" placeholder="Search service..." Style="width:220px; padding:7px 12px;" />
                                <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="salon-btn-secondary" OnClick="btnSearch_Click" Style="padding:7px 14px;" />
                            </asp:Panel>
                        </asp:Panel>

                        <asp:Panel ID="pnlTableWrap" runat="server" CssClass="admin-table-responsive">
                            <asp:Repeater ID="rptServices" runat="server" OnItemCommand="rptServices_ItemCommand">
                                <HeaderTemplate>
                                    <table class="admin-table">
                                        <thead>
                                            <tr>
                                                <th>Icon</th>
                                                <th>Service Name</th>
                                                <th>Category</th>
                                                <th>Price</th>
                                                <th>Duration</th>
                                                <th>Status</th>
                                                <th>Actions</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                </HeaderTemplate>
                                <ItemTemplate>
                                    <tr>
                                        <td>
                                            <asp:Image ID="imgIcon" runat="server" ImageUrl='<%# Eval("IconUrl") %>' CssClass="salon-service-icon-thumb" AlternateText="Icon" />
                                        </td>
                                        <td><asp:Label ID="lblName" runat="server" Text='<%# Server.HtmlEncode(Eval("ServiceName").ToString()) %>' /></td>
                                        <td><asp:Label ID="lblCat" runat="server" Text='<%# Server.HtmlEncode(Eval("Category").ToString()) %>' /></td>
                                        <td><asp:Label ID="lblPrice" runat="server" Text='<%# "&#8377;" + Convert.ToDecimal(Eval("Price")).ToString("N0") %>' /></td>
                                        <td><asp:Label ID="lblDur" runat="server" Text='<%# Server.HtmlEncode(Eval("Duration").ToString()) %>' /></td>
                                        <td>
                                            <asp:Label ID="lblStat" runat="server"
                                                CssClass='<%# Eval("Status").ToString() == "Active" ? "admin-status-badge admin-status-active" : "admin-status-badge admin-status-cancelled" %>'
                                                Text='<%# Eval("Status") %>' />
                                        </td>
                                        <td>
                                            <asp:Button ID="btnEdit" runat="server" Text="Edit" CssClass="salon-action-btn-sm"
                                                CommandName="EditService" CommandArgument='<%# Eval("ServiceId") %>' />
                                            <asp:Button ID="btnDelete" runat="server" Text="Delete" CssClass="salon-action-btn-danger"
                                                CommandName="DeleteService" CommandArgument='<%# Eval("ServiceId") %>'
                                                OnClientClick="return confirm('Delete this service from your salon?');" />
                                        </td>
                                    </tr>
                                </ItemTemplate>
                                <FooterTemplate>
                                        </tbody>
                                    </table>
                                </FooterTemplate>
                            </asp:Repeater>

                            <asp:Panel ID="pnlNoServices" runat="server" Visible="false" Style="padding: 24px; text-align: center; color: #7c6b5a;">
                                <asp:Label ID="lblNoServices" runat="server" Text="No services found for your salon." />
                            </asp:Panel>
                        </asp:Panel>
                    </asp:Panel>

                </asp:Panel>
            </asp:Panel>

        </asp:Panel>
    </form>
</body>
</html>
