<%@ Page Title="Stylio | Salon Owner Login" Language="C#" AutoEventWireup="true" CodeBehind="SalonLogin.aspx.cs" Inherits="Stylio_Salon.SalonLogin" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Stylio - Salon Owner Login</title>
    <link rel="stylesheet" type="text/css" href="../Styles/Site.css" />
    <link rel="stylesheet" type="text/css" href="../Styles/SalonAdmin.css" />
</head>
<body>
    <form id="frmSalonLogin" runat="server" defaultbutton="btnLogin">

        <asp:Panel ID="pnlAuthBody" runat="server" CssClass="auth-page-body">
            <asp:Panel ID="pnlAuthCard" runat="server" CssClass="auth-card">

                <asp:Panel ID="pnlBrandTop" runat="server" Style="text-align: center; margin-bottom: 12px;">
                    <asp:Image ID="imgLogo" runat="server" ImageUrl="~/Images/stylio_logo.png" AlternateText="Stylio" Style="height: 44px;" />
                </asp:Panel>

                <asp:Label ID="lblLoginHeading" runat="server" CssClass="auth-title" Text="Salon Owner Panel" />
                <asp:Label ID="lblLoginSub" runat="server" Style="display:block; text-align:center; color:#7c6b5a; font-size:13px; margin-bottom:18px;"
                    Text="Sign in to manage your salon services, bookings &amp; reviews" />

                <asp:Label ID="lblErrorMessage" runat="server" CssClass="summary-error" Visible="false" />

                <asp:Panel ID="pnlEmailGroup" runat="server" CssClass="form-group">
                    <asp:Label ID="lblEmail" runat="server" AssociatedControlID="txtEmail"
                        CssClass="form-label" Text="Salon Name / Salon ID / Email" />
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-input"
                        TextMode="SingleLine" placeholder="Enter Salon Name, Salon ID, or Email" />
                    <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                        ControlToValidate="txtEmail" CssClass="field-error"
                        ErrorMessage="Salon Name, ID, or Email is required." Display="Dynamic" ValidationGroup="SalonLogin" />
                </asp:Panel>

                <asp:Panel ID="pnlPasswordGroup" runat="server" CssClass="form-group">
                    <asp:Label ID="lblPassword" runat="server" AssociatedControlID="txtPassword"
                        CssClass="form-label" Text="Password" />
                    <asp:TextBox ID="txtPassword" runat="server" CssClass="form-input"
                        TextMode="Password" placeholder="Enter your password" />
                    <asp:RequiredFieldValidator ID="rfvPassword" runat="server"
                        ControlToValidate="txtPassword" CssClass="field-error"
                        ErrorMessage="Password is required." Display="Dynamic" ValidationGroup="SalonLogin" />
                </asp:Panel>

                <asp:Button ID="btnLogin" runat="server" Text="Login to Salon Panel" CssClass="btn-primary-wide"
                    OnClick="btnLogin_Click" ValidationGroup="SalonLogin" />

                <asp:Panel ID="pnlHintBox" runat="server" CssClass="salon-login-hint-box">
                    <asp:Label ID="lblHintTitle" runat="server" CssClass="salon-login-hint-title" Text="Salon Owner Accounts (Default Password: &lt;Salon Name&gt;123)" />
                    <asp:Repeater ID="rptSalonHints" runat="server">
                        <ItemTemplate>
                            <asp:Label ID="lblHintItem" runat="server" CssClass="salon-login-hint-item"
                                Text='<%# "ID: " + Eval("SalonName") + " (or #" + Eval("SalonId") + ") | Pwd: " + Eval("SalonName") + "123" %>' />
                        </ItemTemplate>
                    </asp:Repeater>
                </asp:Panel>

                <asp:Panel ID="pnlBackRow" runat="server" Style="text-align: center; margin-top: 16px;">
                    <asp:HyperLink ID="lnkBackHome" runat="server" NavigateUrl="~/Default.aspx" CssClass="link-accent" Text="← Back to Website" />
                </asp:Panel>

            </asp:Panel>
        </asp:Panel>

    </form>
</body>
</html>
