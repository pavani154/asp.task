using System;
using System.Web.UI;

namespace asp.task
{
    public partial class task_2__DROP_DOWN_LIST_WITH_CASCADING : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void ddlstate_SelectedIndexChanged(object sender, EventArgs e)
        {
            ddlcity.Items.Clear();

            if (ddlstate.SelectedIndex == 1)
            {
                ddlcity.Items.Add("GUNTUR");
                ddlcity.Items.Add("VIZAG");
                ddlcity.Items.Add("VIJAYAWADA");
            }
            else if (ddlstate.SelectedIndex == 2)
            {
                ddlcity.Items.Add("WARANGAL");
                ddlcity.Items.Add("KARIMNAGAR");
                ddlcity.Items.Add("GOLKONDA");
            }
            else if (ddlstate.SelectedIndex == 3)
            {
                ddlcity.Items.Add("COIMBATORE");
                ddlcity.Items.Add("CHENNAI");
                ddlcity.Items.Add("MYSORE");
            }
        }

        protected void btnsubmit_Click(object sender, EventArgs e)
        {
            lblmsg.Text = "Name : " + txtfirstname.Text + " " + txtlastname.Text +
                          "<br>Email : " + txtmail.Text +
                          "<br>Phone : " + phoneno.Text +
                          "<br>State : " + ddlstate.SelectedItem.Text +
                          "<br>City : " + ddlcity.SelectedItem.Text;
        }
    }
}