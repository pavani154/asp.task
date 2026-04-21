<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TASK1 employeedetails.aspx.cs" Inherits="asp.task.task1employeedetails" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<title>Employee Registration</title>
</head>
<body>
<form id="form1" runat="server">
<div>

<h3>EMPLOYEE REGISTRATION</h3>

<asp:Label ID="lblfirstname" runat="server" Text="Enter First Name"></asp:Label>
<asp:TextBox ID="txtfirstname" runat="server"></asp:TextBox>

<asp:RequiredFieldValidator ID="rfvfirstname" runat="server"
ControlToValidate="txtfirstname"
ErrorMessage="Please enter first name"
ForeColor="Red">
</asp:RequiredFieldValidator>
<br /><br />


<asp:Label ID="lbllastname" runat="server" Text="Enter Last Name"></asp:Label>
<asp:TextBox ID="txtlastname" runat="server"></asp:TextBox>

<asp:RequiredFieldValidator ID="rfvlastname" runat="server"
ControlToValidate="txtlastname"
ErrorMessage="Please enter last name"
ForeColor="Red">
</asp:RequiredFieldValidator>
<br /><br />


<asp:Label ID="lblemail" runat="server" Text="Enter Email"></asp:Label>
<asp:TextBox ID="txtemail" runat="server"></asp:TextBox>

<asp:RequiredFieldValidator ID="rfvemail" runat="server"
ControlToValidate="txtemail"
ErrorMessage="Please enter email"
ForeColor="Red">
</asp:RequiredFieldValidator>
<br /><br />


<asp:Label ID="Label1" runat="server" Text="Gender"></asp:Label>

<asp:RadioButtonList ID="rblgender" runat="server">
<asp:ListItem Text="Male" Value="Male"></asp:ListItem>
<asp:ListItem Text="Female" Value="Female"></asp:ListItem>
</asp:RadioButtonList>

<asp:RequiredFieldValidator ID="rfvgender" runat="server"
ControlToValidate="rblgender"
ErrorMessage="Please select gender"
ForeColor="Red">
</asp:RequiredFieldValidator>

<br /><br />


<asp:Label ID="lblstate" runat="server" Text="Select State"></asp:Label>

<asp:DropDownList ID="ddlstate" runat="server">
<asp:ListItem Value="">---Select State---</asp:ListItem>
<asp:ListItem>ANDHRA PRADESH</asp:ListItem>
<asp:ListItem>TELANGANA</asp:ListItem>
<asp:ListItem>TAMILNADU</asp:ListItem>
</asp:DropDownList>

<asp:RequiredFieldValidator ID="rfvstate" runat="server"
ControlToValidate="ddlstate"
InitialValue=""
ErrorMessage="Please select state"
ForeColor="Red">
</asp:RequiredFieldValidator>

<br /><br />


<asp:Label ID="lblcity" runat="server" Text="Select City"></asp:Label>

<asp:DropDownList ID="ddlcity" runat="server">
<asp:ListItem Value="">---Select City---</asp:ListItem>
<asp:ListItem>VISAKHAPATNAM</asp:ListItem>
<asp:ListItem>GUNTUR</asp:ListItem>
<asp:ListItem>VIJAYAWADA</asp:ListItem>
<asp:ListItem>WARANGAL</asp:ListItem>
<asp:ListItem>CHENNAI</asp:ListItem>
</asp:DropDownList>

<asp:RequiredFieldValidator ID="rfvcity" runat="server"
ControlToValidate="ddlcity"
InitialValue=""
ErrorMessage="Please select city"
ForeColor="Red">
</asp:RequiredFieldValidator>

<br /><br />

<asp:Button ID="btnsubmit" runat="server" Text="Submit" OnClick="btnsubmit_Click" />

<br /><br />

<asp:Label ID="lblmsg" runat="server"></asp:Label>

</div>
</form>
</body>
</html>