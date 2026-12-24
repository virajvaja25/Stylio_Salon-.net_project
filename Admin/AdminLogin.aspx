<%@ Page Title="Stylio | Admin Login" Language="C#" AutoEventWireup="true" CodeBehind="AdminLogin.aspx.cs" Inherits="Stylio_Salon.AdminLogin" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Stylio - Admin Login</title>
    <link rel="stylesheet" type="text/css" href="../Styles/Admin.css" />
</head>
<body>
    <form id="frmAdminLogin" runat="server" defaultbutton="btnLogin">
        <asp:Panel ID="pnlLoginPage" runat="server" CssClass="admin-login-page">

            <%-- Topbar with Admin Logo Box --%>
            <asp:Panel ID="pnlLoginTopbar" runat="server" CssClass="admin-login-topbar">
                <asp:Panel ID="pnlLogoBox" runat="server" CssClass="admin-login-logo-box">
                    <asp:Image ID="imgAdminLogo" runat="server" ImageUrl="~/Images/admin_logo.png" AlternateText="Stylio Admin Panel" CssClass="admin-logo-img" />
                </asp:Panel>
            </asp:Panel>

            <%-- Centered Login Card --%>
            <asp:Panel ID="pnlCenterArea" runat="server" CssClass="admin-login-center-area">
                <asp:Panel ID="pnlAuthCard" runat="server" CssClass="admin-login-card">

                    <asp:Label ID="lblLoginHeading" runat="server" CssClass="admin-login-title" Text="Admin Login" />

                    <asp:Panel ID="pnlEmailGroup" runat="server" CssClass="admin-form-group">
                        <asp:Label ID="lblEmail" runat="server" AssociatedControlID="txtEmail"
                            CssClass="admin-form-label" Text="Admin ID / Salon ID" />
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="admin-form-input"
                            TextMode="SingleLine" placeholder="Enter Email, Salon Name, or ID" />
                        <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                            ControlToValidate="txtEmail" CssClass="admin-login-error"
                            ErrorMessage="Email or Salon ID is required." Display="Dynamic" ValidationGroup="AdminLogin" />
                    </asp:Panel>

                    <asp:Panel ID="pnlPasswordGroup" runat="server" CssClass="admin-form-group">
                        <asp:Label ID="lblPassword" runat="server" AssociatedControlID="txtPassword"
                            CssClass="admin-form-label" Text="Password" />
                        <asp:TextBox ID="txtPassword" runat="server" CssClass="admin-form-input"
                            TextMode="Password" placeholder="Enter Your password" />
                        <asp:RequiredFieldValidator ID="rfvPassword" runat="server"
                            ControlToValidate="txtPassword" CssClass="admin-login-error"
                            ErrorMessage="Password is required." Display="Dynamic" ValidationGroup="AdminLogin" />
                    </asp:Panel>

                    <asp:Panel ID="pnlForgotRow" runat="server" CssClass="admin-forgot-pwd-row">
                        <asp:HyperLink ID="lnkForgotPassword" runat="server" CssClass="admin-forgot-pwd-link"
                            Text="Forget password ?" NavigateUrl="~/ForgotPassword.aspx" />
                    </asp:Panel>

                    <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn-admin-login"
                        OnClick="btnLogin_Click" ValidationGroup="AdminLogin" />

                    <asp:Label ID="lblErrorMessage" runat="server" CssClass="admin-login-error" Visible="false" />

                    <asp:Panel ID="pnlLinksRow" runat="server" Style="display:flex; justify-content:space-between; margin-top:18px; font-size:13px;">
                        <asp:HyperLink ID="lnkSalonLogin" runat="server" NavigateUrl="~/SalonAdmin/SalonLogin.aspx" CssClass="admin-forgot-pwd-link" Text="Salon Owner Portal →" />
                        <asp:HyperLink ID="lnkBackHome" runat="server" NavigateUrl="~/Default.aspx" CssClass="admin-forgot-pwd-link" Text="← Website" />
                    </asp:Panel>

                </asp:Panel>
            </asp:Panel>

        </asp:Panel>
    </form>
</body>
</html>
