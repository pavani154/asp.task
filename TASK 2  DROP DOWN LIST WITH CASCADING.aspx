<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TASK 2  DROP DOWN LIST WITH CASCADING.aspx.cs" Inherits="asp.task.task_2__DROP_DOWN_LIST_WITH_CASCADING" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<title>Cascading DropDownList</title>
</head>
<body>
<form id="form1" runat="server">
<div>

<h3>STUDENT  Details</h3>

  First Name :
<asp:TextBox ID="txtfirstname" runat="server"></asp:TextBox>
<asp:RequiredFieldValidator ID="rfvfirstname" runat="server"
ControlToValidate="txtfirstname"
ErrorMessage="Enter First Name"
ForeColor="Red">
</asp:RequiredFieldValidator>

<br /><br />

Last Name :
<asp:TextBox ID="txtlastname" runat="server"></asp:TextBox>
<asp:RequiredFieldValidator ID="rfvlastname" runat="server"
ControlToValidate="txtlastname"
ErrorMessage="Enter Last Name"
ForeColor="Red">
</asp:RequiredFieldValidator>

<br /><br />

Email :
<asp:TextBox ID="txtmail" runat="server"></asp:TextBox>
<asp:RequiredFieldValidator ID="rfvmail" runat="server"
ControlToValidate="txtmail"
ErrorMessage="Enter Email"
ForeColor="Red">
</asp:RequiredFieldValidator>

<br /><br />

Phone No :
<asp:TextBox ID="phoneno" runat="server"></asp:TextBox>
<asp:RequiredFieldValidator ID="rfvphoneno" runat="server"
ControlToValidate="phoneno"
ErrorMessage="Enter Phone Number"
ForeColor="Red">
</asp:RequiredFieldValidator>

<br /><br />

Select State :

<asp:DropDownList ID="ddlstate" runat="server"
AutoPostBack="true"
OnSelectedIndexChanged="ddlstate_SelectedIndexChanged">

<asp:ListItem Value="">---Select State---</asp:ListItem>
<asp:ListItem>Andhra Pradesh</asp:ListItem>
<asp:ListItem>Telangana</asp:ListItem>
<asp:ListItem>TamilNadu</asp:ListItem>

</asp:DropDownList>

<asp:RequiredFieldValidator ID="rfvstate" runat="server"
ControlToValidate="ddlstate"
InitialValue=""
ErrorMessage="Please select state"
ForeColor="Red">
</asp:RequiredFieldValidator>

<br /><br />

Select City :

<asp:DropDownList ID="ddlcity" runat="server"></asp:DropDownList>


<br /><br />

<asp:Button ID="btnsubmit" runat="server" Text="Submit" OnClick="btnsubmit_Click" />

<br /><br />

<asp:Label ID="lblmsg" runat="server"></asp:Label>

</div>
</form>
</body>
</html>