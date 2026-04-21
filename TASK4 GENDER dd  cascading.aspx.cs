using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace asp.task
{
    public partial class TaskCheckCascadingDrop : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ddlstate.Items.Add("--Select State--");
                ddlcity.Items.Add("--Select City--");
            }
        }

        protected void ddlcountry_SelectedIndexChanged(object sender, EventArgs e)
        {
            ddlstate.Items.Clear();
            ddlcity.Items.Clear();

            ddlstate.Items.Add("--Select State--");

            if (ddlcountry.SelectedItem.Text == "USA")
            {
                ddlstate.Items.Add("California");
                ddlstate.Items.Add("Colorado");
                ddlstate.Items.Add("Georgia");
            }
            else if (ddlcountry.SelectedItem.Text == "South Korea")
            {
                ddlstate.Items.Add("Busan");
                ddlstate.Items.Add("North Jeolla");
                ddlstate.Items.Add("Gangwon");
            }
            else if (ddlcountry.SelectedItem.Text == "India")
            {
                ddlstate.Items.Add("Andhra Pradesh");
                ddlstate.Items.Add("Assam");
                ddlstate.Items.Add("Arunachal Pradesh");
            }
        }

        protected void ddlstate_SelectedIndexChanged(object sender, EventArgs e)
        {
            ddlcity.Items.Clear();
            ddlcity.Items.Add("--Select City--");

            if (ddlstate.SelectedItem.Text == "California")
            {
                ddlcity.Items.Add("Los Angeles");
                ddlcity.Items.Add("San Diego");
                ddlcity.Items.Add("Phoenix");
            }
            else if (ddlstate.SelectedItem.Text == "Colorado")
            {
                ddlcity.Items.Add("Denver");
                ddlcity.Items.Add("Aurora");
                ddlcity.Items.Add("Lakewood");
                ddlcity.Items.Add("Pueblo");
            }
            else if (ddlstate.SelectedItem.Text == "Georgia")
            {
                ddlcity.Items.Add("Atlanta");
                ddlcity.Items.Add("Augusta");
                ddlcity.Items.Add("Savannah");
                ddlcity.Items.Add("Columbus");
            }
            else if (ddlstate.SelectedItem.Text == "Busan")
            {
                ddlcity.Items.Add("Metropolitan");
                ddlcity.Items.Add("Hanja");
                ddlcity.Items.Add("Hwangnyeong");
            }
            else if (ddlstate.SelectedItem.Text == "North Jeolla")
            {
                ddlcity.Items.Add("Gunsan");
                ddlcity.Items.Add("Namwon");
                ddlcity.Items.Add("Wanju");
            }
            else if (ddlstate.SelectedItem.Text == "Gangwon")
            {
                ddlcity.Items.Add("Gangneung");
                ddlcity.Items.Add("Chuncheon");
                ddlcity.Items.Add("Donghae");
            }
            else if (ddlstate.SelectedItem.Text == "Andhra Pradesh")
            {
                ddlcity.Items.Add("Vijayawada");
                ddlcity.Items.Add("Visakhapatnam");
                ddlcity.Items.Add("Guntur");
                ddlcity.Items.Add("Kurnool");
            }
            else if (ddlstate.SelectedItem.Text == "Assam")
            {
                ddlcity.Items.Add("Guwahati");
                ddlcity.Items.Add("Jorhat");
                ddlcity.Items.Add("Silchar");
            }
            else if (ddlstate.SelectedItem.Text == "Arunachal Pradesh")
            {
                ddlcity.Items.Add("Tawang");
                ddlcity.Items.Add("Dirang");
                ddlcity.Items.Add("Itanagar");
            }
        }

        protected void btnsubmit_Click(object sender, EventArgs e)
        {
            string hobbies = "";

            foreach (ListItem item in Checkhobbies.Items)
            {
                if (item.Selected)
                {
                    hobbies += item.Text + " ";
                }
            }

            lblmsg.Text =
                "Name : " + txtfirstname.Text + " " + txtlastname.Text +
                "<br>Email : " + txtmail.Text +
                "<br>Phone : " + txtphoneno.Text +
                "<br>Gender : " + gender.SelectedItem.Text +
                "<br>Hobbies : " + hobbies +
                "<br>Country : " + ddlcountry.SelectedItem.Text +
                "<br>State : " + ddlstate.SelectedItem.Text +
                "<br>City : " + ddlcity.SelectedItem.Text;
        }
    }
}