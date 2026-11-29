using System.Web.Mvc;
using Pricing;

namespace Web.Controllers
{
    public class QuoteController : Controller
    {
        public ActionResult Get(string sku, int quantity, double unitPrice)
        {
            Quote quote = new QuoteCalculator().Calculate(sku, quantity, unitPrice);
            return Json(quote, JsonRequestBehavior.AllowGet);
        }
    }
}
