<%@ Page Title="Stylio | Salon Owner Login" Language="C#" AutoEventWireup="true" CodeBehind="SalonLogin.aspx.cs" Inherits="Stylio_Salon.SalonLogin" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Stylio - Salon Owner Login</title>
    <link rel="stylesheet" type="text/css" href="../Styles/Admin.css" />
    <link rel="stylesheet" type="text/css" href="../Styles/SalonAdmin.css" />
</head>
<body>
    <form id="frmSalonLogin" runat="server" defaultbutton="btnLogin">
        <asp:Panel ID="pnlLoginPage" runat="server" CssClass="admin-login-page">

            <asp:Panel ID="pnlLoginTopbar" runat="server" CssClass="admin-login-topbar">
                <asp:Panel ID="pnlLogoBox" runat="server" CssClass="admin-login-logo-box">
                    <asp:Image ID="imgLogo" runat="server" ImageUrl="~/Images/admin_logo.png" AlternateText="Stylio Salon Panel" CssClass="admin-logo-img" />
                </asp:Panel>
            </asp:Panel>

            <asp:Panel ID="pnlCenterArea" runat="server" CssClass="admin-login-center-area">
                <asp:Panel ID="pnlAuthCard" runat="server" CssClass="admin-login-card" Style="width: 420px;">

                    <asp:Label ID="lblLoginHeading" runat="server" CssClass="admin-login-title" Text="Salon Owner Login" />

                    <asp:Panel ID="pnlEmailGroup" runat="server" CssClass="admin-form-group">
                        <asp:Label ID="lblEmail" runat="server" AssociatedControlID="txtEmail"
                            CssClass="admin-form-label" Text="Salon Name / Salon ID / Email" />
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="admin-form-input"
                            TextMode="SingleLine" placeholder="Enter Salon Name, Salon ID, or Email" />
                        <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                            ControlToValidate="txtEmail" CssClass="admin-login-error"
                            ErrorMessage="Salon Name, ID, or Email is required." Display="Dynamic" ValidationGroup="SalonLogin" />
                    </asp:Panel>

                    <asp:Panel ID="pnlPasswordGroup" runat="server" CssClass="admin-form-group">
                        <asp:Label ID="lblPassword" runat="server" AssociatedControlID="txtPassword"
                            CssClass="admin-form-label" Text="Password" />
                        <asp:TextBox ID="txtPassword" runat="server" CssClass="admin-form-input"
                            TextMode="Password" placeholder="Enter your password" />
                        <asp:RequiredFieldValidator ID="rfvPassword" runat="server"
                            ControlToValidate="txtPassword" CssClass="admin-login-error"
                            ErrorMessage="Password is required." Display="Dynamic" ValidationGroup="SalonLogin" />
                    </asp:Panel>

                    <asp:Button ID="btnLogin" runat="server" Text="Login to Salon Panel" CssClass="btn-admin-login"
                        OnClick="btnLogin_Click" ValidationGroup="SalonLogin" />

                    <asp:Label ID="lblErrorMessage" runat="server" CssClass="admin-login-error" Visible="false" />

                    <asp:Panel ID="pnlHintBox" runat="server" CssClass="salon-login-hint-box">
                        <asp:Label ID="lblHintTitle" runat="server" CssClass="salon-login-hint-title" Text="Salon Owner Accounts (Unique Password Per Salon)" />
                        <asp:Repeater ID="rptSalonHints" runat="server">
                            <ItemTemplate>
                                <asp:Label ID="lblHintItem" runat="server" CssClass="salon-login-hint-item"
                                    Text='<%# "ID: " + Eval("SalonName") + " (#" + Eval("SalonId") + ") | Pwd: " + Eval("Password") %>' />
                            </ItemTemplate>
                        </asp:Repeater>
                    </asp:Panel>

                    <asp:Panel ID="pnlBackRow" runat="server" Style="display:flex; justify-content:space-between; margin-top:16px; font-size:13px;">
                        <asp:HyperLink ID="lnkSuperAdmin" runat="server" NavigateUrl="~/Admin/AdminLogin.aspx" CssClass="admin-forgot-pwd-link" Text="Super Admin Login →" />
                        <asp:HyperLink ID="lnkBackHome" runat="server" NavigateUrl="~/Default.aspx" CssClass="admin-forgot-pwd-link" Text="← Website" />
                    </asp:Panel>

                </asp:Panel>
            </asp:Panel>

        </asp:Panel>
    </form>
</body>
</html>
