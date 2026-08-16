using System;
using System.Text;
using System.Web.UI.WebControls;

namespace OnlineEvent
{
    public partial class WebForm11 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            if (Page.IsValid == false)
            {
                return;
            }

            // Get selected events
            StringBuilder events = new StringBuilder();

            foreach (ListItem item in cblEvent.Items)
            {
                if (item.Selected)
                {
                    events.Append(item.Text);
                    events.Append(", ");
                }
            }

            string selectedEvents = events.ToString();

            if (selectedEvents == "")
            {
                selectedEvents = "No event selected";
            }
            else
            {
                selectedEvents =
                    selectedEvents.TrimEnd(',', ' ');
            }


            // Get selected calendar date
            string eventDate;

            if (calEventDate.SelectedDate != DateTime.MinValue)
            {
                eventDate =
                    calEventDate.SelectedDate.ToString("dd-MM-yyyy");
            }
            else
            {
                eventDate = "No date selected";
            }


            // Display result
            lblResult.Text =
                "<hr/>" +
                "<h3>Registration Successful!</h3>" +

                "Name : " + txtName.Text + "<br/>" +

                "GR No : " + txtGRNo.Text + "<br/>" +

                "Email : " + txtEmail.Text + "<br/>" +

                "Age : " + txtAge.Text + "<br/>" +

                "Gender : " + rblGender.SelectedValue + "<br/>" +

                "Branch : " + ddlBranch.SelectedItem.Text + "<br/>" +

                "Event : " + selectedEvents + "<br/>" +

                "Event Date : " + eventDate;
        }
    }
}