<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="WebForm1.aspx.cs"
    Inherits="OnlineEvent.WebForm11" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">

    <title>Online Event Registration</title>

    <style type="text/css">

        body
        {
            font-family: Arial;
            background-color: #f2f2f2;
            margin: 20px;
        }

        .main
        {
            width: 800px;
            margin: auto;
            background-color: white;
            padding: 20px;
            border: 1px solid #cccccc;
        }

        h2
        {
            text-align: center;
            color: darkblue;
        }

        table
        {
            width: 100%;
            border-collapse: collapse;
        }

        td
        {
            padding: 10px;
        }

        .label
        {
            font-weight: bold;
            width: 180px;
        }

        .textbox
        {
            width: 300px;
            height: 25px;
        }

        .dropdown
        {
            width: 310px;
            height: 30px;
        }

        .button
        {
            background-color: darkblue;
            color: white;
            padding: 10px 25px;
            border: none;
            cursor: pointer;
        }

        .error
        {
            color: red;
        }

        .result
        {
            color: green;
            font-size: 16px;
        }

        .eventImage
        {
            width: 500px;
            height: auto;
            border: 1px solid #cccccc;
        }

    </style>

</head>

<body>

<form id="form1" runat="server">

<div class="main">

    <h2>Online Event Registration Form</h2>

    <table>

        <!-- NAME -->

        <tr>
            <td class="label">
                Name
            </td>

            <td>
                <asp:TextBox
                    ID="txtName"
                    runat="server"
                    CssClass="textbox">
                </asp:TextBox>

                <asp:RequiredFieldValidator
                    ID="rfvName"
                    runat="server"
                    ControlToValidate="txtName"
                    ErrorMessage="Enter Name"
                    CssClass="error">
                </asp:RequiredFieldValidator>
            </td>
        </tr>


        <!-- GR NO -->

        <tr>
            <td class="label">
                GR No
            </td>

            <td>
                <asp:TextBox
                    ID="txtGRNo"
                    runat="server"
                    CssClass="textbox">
                </asp:TextBox>

                <asp:RequiredFieldValidator
                    ID="rfvGRNo"
                    runat="server"
                    ControlToValidate="txtGRNo"
                    ErrorMessage="Enter GR No"
                    CssClass="error">
                </asp:RequiredFieldValidator>
            </td>
        </tr>


        <!-- EMAIL -->

        <tr>
            <td class="label">
                Email
            </td>

            <td>
                <asp:TextBox
                    ID="txtEmail"
                    runat="server"
                    CssClass="textbox">
                </asp:TextBox>

                <asp:RequiredFieldValidator
                    ID="rfvEmail"
                    runat="server"
                    ControlToValidate="txtEmail"
                    ErrorMessage="Enter Email"
                    CssClass="error">
                </asp:RequiredFieldValidator>

                <br />

                <asp:RegularExpressionValidator
                    ID="revEmail"
                    runat="server"
                    ControlToValidate="txtEmail"
                    ErrorMessage="Enter valid Email"
                    ValidationExpression="\w+([-.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                    CssClass="error">
                </asp:RegularExpressionValidator>
            </td>
        </tr>


        <!-- AGE -->

        <tr>
            <td class="label">
                Age
            </td>

            <td>
                <asp:TextBox
                    ID="txtAge"
                    runat="server"
                    CssClass="textbox">
                </asp:TextBox>

                <asp:RequiredFieldValidator
                    ID="rfvAge"
                    runat="server"
                    ControlToValidate="txtAge"
                    ErrorMessage="Enter Age"
                    CssClass="error">
                </asp:RequiredFieldValidator>

                <br />

                <asp:RangeValidator
                    ID="rvAge"
                    runat="server"
                    ControlToValidate="txtAge"
                    MinimumValue="16"
                    MaximumValue="60"
                    Type="Integer"
                    ErrorMessage="Age must be between 16 and 60"
                    CssClass="error">
                </asp:RangeValidator>
            </td>
        </tr>


        <!-- PASSWORD -->

        <tr>
            <td class="label">
                Password
            </td>

            <td>
                <asp:TextBox
                    ID="txtPassword"
                    runat="server"
                    TextMode="Password"
                    CssClass="textbox">
                </asp:TextBox>

                <asp:RequiredFieldValidator
                    ID="rfvPassword"
                    runat="server"
                    ControlToValidate="txtPassword"
                    ErrorMessage="Enter Password"
                    CssClass="error">
                </asp:RequiredFieldValidator>
            </td>
        </tr>


        <!-- CONFIRM PASSWORD -->

        <tr>
            <td class="label">
                Confirm Password
            </td>

            <td>
                <asp:TextBox
                    ID="txtConfirmPassword"
                    runat="server"
                    TextMode="Password"
                    CssClass="textbox">
                </asp:TextBox>

                <asp:CompareValidator
                    ID="cvPassword"
                    runat="server"
                    ControlToValidate="txtConfirmPassword"
                    ControlToCompare="txtPassword"
                    ErrorMessage="Password does not match"
                    CssClass="error">
                </asp:CompareValidator>
            </td>
        </tr>


        <!-- GENDER -->

        <tr>
            <td class="label">
                Gender
            </td>

            <td>

                <asp:RadioButtonList
                    ID="rblGender"
                    runat="server"
                    RepeatDirection="Horizontal">

                    <asp:ListItem>Male</asp:ListItem>
                    <asp:ListItem>Female</asp:ListItem>

                </asp:RadioButtonList>

            </td>
        </tr>


        <!-- BRANCH -->

        <tr>
            <td class="label">
                Branch
            </td>

            <td>

                <asp:DropDownList
                    ID="ddlBranch"
                    runat="server"
                    CssClass="dropdown">

                    <asp:ListItem>Select Branch</asp:ListItem>
                    <asp:ListItem>Computer Engineering</asp:ListItem>
                    <asp:ListItem>CSE</asp:ListItem>
                    <asp:ListItem>AI</asp:ListItem>
                    <asp:ListItem>AI &amp; ML</asp:ListItem>
                    <asp:ListItem>Information Technology</asp:ListItem>

                </asp:DropDownList>

            </td>
        </tr>


        <!-- EVENT CHECKBOX -->

        <tr>
            <td class="label">
                Select Event
            </td>

            <td>

                <asp:CheckBoxList
                    ID="cblEvent"
                    runat="server">

                    <asp:ListItem>Coding Competition</asp:ListItem>
                    <asp:ListItem>Hackathon</asp:ListItem>
                    <asp:ListItem>Technical Quiz</asp:ListItem>
                    <asp:ListItem>Paper Presentation</asp:ListItem>
                    <asp:ListItem>Project Exhibition</asp:ListItem>

                </asp:CheckBoxList>

            </td>
        </tr>


        <!-- CALENDAR -->

        <tr>
            <td class="label">
                Event Date
            </td>

            <td>

                <asp:Calendar
                    ID="calEventDate"
                    runat="server"
                    BackColor="White"
                    BorderColor="#999999"
                    CellPadding="4"
                    DayNameFormat="Shortest"
                    Font-Names="Arial"
                    Font-Size="10pt"
                    ForeColor="Black"
                    SelectionMode="Day">

                    <SelectedDayStyle
                        BackColor="DarkBlue"
                        Font-Bold="True"
                        ForeColor="White" />

                    <TodayDayStyle
                        BackColor="#CCCCCC"
                        ForeColor="Black" />

                    <DayHeaderStyle
                        BackColor="#CCCCCC"
                        Font-Bold="True"
                        Font-Size="8pt" />

                </asp:Calendar>

            </td>
        </tr>


        <!-- PHOTO AFTER CALENDAR -->

        <tr>
            <td class="label">
                Event Photo
            </td>

            <td>

                <asp:Image
                    ID="imgEvent"
                    runat="server"
                    ImageUrl="~/Images/images.jpg"
                    Width="500px"
                    AlternateText="Event Photo"
                    CssClass="eventImage" />

            </td>
        </tr>


        <!-- REGISTER BUTTON -->

        <tr>
            <td>
            </td>

            <td>

                <asp:Button
                    ID="btnSubmit"
                    runat="server"
                    Text="Register"
                    CssClass="button"
                    OnClick="btnSubmit_Click" />

            </td>
        </tr>


        <!-- RESULT -->

        <tr>
            <td colspan="2">

                <asp:Label
                    ID="lblResult"
                    runat="server"
                    CssClass="result">
                </asp:Label>

            </td>
        </tr>

    </table>

</div>

</form>

</body>

</html>