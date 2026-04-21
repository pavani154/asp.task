<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TaskCheckCascadingDrop.aspx.cs" Inherits="asp.task.TaskCheckCascadingDrop" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<title>Registration Form</title>
</head>

<body>
<form id="form1" runat="server">

<h2>ADMIN Registration</h2>

First Name :
<asp:TextBox ID="txtfirstname" runat="server"></asp:TextBox>
<asp:RequiredFieldValidator ID="rfvfirstname" runat="server"
ControlToValidate="txtfirstname"
ErrorMessage="Enter First Name"
ForeColor="Red" />

<br /><br />

Last Name :
<asp:TextBox ID="txtlastname" runat="server"></asp:TextBox>
<asp:RequiredFieldValidator ID="rfvlastname" runat="server"
ControlToValidate="txtlastname"
ErrorMessage="Enter Last Name"
ForeColor="Red" />

<br /><br />

Email :
<asp:TextBox ID="txtmail" runat="server"></asp:TextBox>
<asp:RequiredFieldValidator ID="rfvmail" runat="server"
ControlToValidate="txtmail"
ErrorMessage="Enter Email"
ForeColor="Red" />

<br /><br />

Phone :
<asp:TextBox ID="txtphoneno" runat="server"></asp:TextBox>
<asp:RequiredFieldValidator ID="rfvphoneno" runat="server"
ControlToValidate="txtphoneno"
ErrorMessage="Enter Phone Number"
ForeColor="Red" />

<br /><br />

Gender :

<asp:DropDownList ID="gender" runat="server">
<asp:ListItem>--Select Gender--</asp:ListItem>
<asp:ListItem>Male</asp:ListItem>
<asp:ListItem>Female</asp:ListItem>
</asp:DropDownList>

<br /><br />

Hobbies :

<asp:CheckBoxList ID="Checkhobbies" runat="server">
<asp:ListItem>Reading</asp:ListItem>
<asp:ListItem>Playing</asp:ListItem>
<asp:ListItem>Sleeping</asp:ListItem>
</asp:CheckBoxList>

<br /><br />

Country :

<asp:DropDownList
ID="ddlcountry"
runat="server"
AutoPostBack="true"
OnSelectedIndexChanged="ddlcountry_SelectedIndexChanged">

<asp:ListItem>--Select Country--</asp:ListItem>
<asp:ListItem>USA</asp:ListItem>
<asp:ListItem>South Korea</asp:ListItem>
<asp:ListItem>India</asp:ListItem>

</asp:DropDownList>

<br /><br />

State :

<asp:DropDownList
ID="ddlstate"
runat="server"
AutoPostBack="true"
OnSelectedIndexChanged="ddlstate_SelectedIndexChanged">
</asp:DropDownList>

<br /><br />

City :

<asp:DropDownList ID="ddlcity" runat="server"></asp:DropDownList>

<br /><br />

<asp:Button ID="btnsubmit"
runat="server"
Text="Submit"
OnClick="btnsubmit_Click" />

<br /><br />

<asp:Label ID="lblmsg" runat="server"></asp:Label>

</form>
</body>
</html>