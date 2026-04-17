using System;
using WebServicesDemo.NumberConversionService;

namespace WebServicesDemo
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnConvertToWord_Click(object sender, EventArgs e)
        {
            string input = txtNumber.Text;
            int result;

            if (int.TryParse(input, out result) && result >= 0)
            {
                NumberConversionSoapTypeClient client = new NumberConversionSoapTypeClient("NumberConversionSoap");

                ulong myNumber = ulong.Parse(txtNumber.Text);
                string serviceResult = client.NumberToWords(myNumber);

                if (serviceResult.Contains("number"))
                {
                    lblNumberInWord.Text = "";
                    lblError.Text = serviceResult;
                }
                else
                {
                    lblNumberInWord.Text = serviceResult;
                    lblError.Text = "";
                }
            }
            else
            {
                lblNumberInWord.Text = "";
                lblError.Text = "Invalid input";
            }
        }
    }
}