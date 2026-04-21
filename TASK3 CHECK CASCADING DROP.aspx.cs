using System;
using System.Web.UI;

namespace asp.task
{
    public partial class task_2__DROP_DOWN_LIST_WITH_CASCADING : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ddlcity.Items.Add("---Select City---");
            }
        }

        protected void ddlstate_SelectedIndexChanged(object sender, EventArgs e)
        {
            ddlcity.Items.Clear();
            ddlcity.Items.Add("---Select City---");

            if (ddlstate.SelectedItem.Text == "Andhra Pradesh")
            {
                ddlcity.Items.Add("Vijayawada");
                ddlcity.Items.Add("Visakhapatnam");
                ddlcity.Items.Add("Guntur");
                ddlcity.Items.Add("Kurnool");
            }
            else if (ddlstate.SelectedItem.Text == "Telangana")
            {
                ddlcity.Items.Add("Hyderabad");
                ddlcity.Items.Add("Warangal");
                ddlcity.Items.Add("Karimnagar");
                ddlcity.Items.Add("Nizamabad");
            }
            else if (ddlstate.SelectedItem.Text == "TamilNadu")
            {
                ddlcity.Items.Add("Chennai");
                ddlcity.Items.Add("Coimbatore");
                ddlcity.Items.Add("Madurai");
                ddlcity.Items.Add("Salem");
            }
        }

        protected void btnsubmit_Click(object sender, EventArgs e)
        {
            lblmsg.Text =
                "Name : " + txtfirstname.Text + " " + txtlastname.Text +
                "<br>Email : " + txtmail.Text +
                "<br>Phone : " + phoneno.Text +
                "<br>State : " + ddlstate.SelectedItem.Text +
                "<br>City : " + ddlcity.SelectedItem.Text;
        }
    }
}