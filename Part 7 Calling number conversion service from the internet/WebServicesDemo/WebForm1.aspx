<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="WebServicesDemo.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <table style="font-family: Arial; border: 1px solid black">
            <tr>
                <td>
                    <b>Enter a number:</b>
                </td>
                <td>
                    <asp:TextBox ID="txtNumber" runat="server"></asp:TextBox>
                    <asp:Button ID="btnConvertToWord" runat="server" Text="Convert To Word"
                        OnClick="btnConvertToWord_Click" />
                </td>
            </tr>
            <tr>
                <td>
                    <b>Number in word :</b>
                </td>
                <td>
                    <asp:Label ID="lblNumberInWord" runat="server"></asp:Label>
                </td>
            </tr>
            <tr>
                <td colspan="2">
                    <asp:Label ID="lblError" runat="server" Font-Bold="true" ForeColor="Red"></asp:Label>
                </td>
            </tr>
        </table>
    </form>
</body>
</html>
