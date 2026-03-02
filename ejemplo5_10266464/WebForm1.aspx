 <%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="ejemplo5_10266464.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:Label runat="server" Font-Bold="true" Text="Category" /><br />
<asp:TextBox runat="server" ID="txtCategory" />
<asp:CustomValidator runat="server" ID="cuvCategory"
    ControlToValidate="txtCategory" Display="Dynamic" ForeColor="Red"
    OnServerValidate="cuvCategory_ServerValidate" SetFocusOnError="true"
    Text=" * Category is invalid. Please enter Clothing, Footwear, or Accessories." /><br />
<asp:Button runat="server" ID="btnSave" OnClick="btnSave_Click"
    Text="Save" />

            protected void cuvCategory_ServerValidate(object source, ServerValidateEventArgs args)
{
    if (args.Value == "Clothing" || args.Value == "Footwear" || args.Value == "Accessories")
    {
        args.IsValid = true;
    }
    else
    {
        args.IsValid = false;
    }
}
        </div>
    </form>
</body>
</html>
