using System;
using System.Web.UI;

namespace asp.task
{
    public partial class task1employeedetails : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnsubmit_Click(object sender, EventArgs e)
        {
            string gender = rblgender.SelectedItem.Text;

            lblmsg.Text = "First Name: " + txtfirstname.Text + "<br>" +
                          "Last Name: " + txtlastname.Text + "<br>" +
                          "Email: " + txtemail.Text + "<br>" +
                          "Gender: " + gender + "<br>" +
                          "State: " + ddlstate.Text + "<br>" +
                          "City: " + ddlcity.Text;
        }
    }
}