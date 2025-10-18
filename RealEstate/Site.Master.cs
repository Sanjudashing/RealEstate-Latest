using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace RealEstate
{
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                SetActiveNav();
            }
        }

        private void SetActiveNav()
        {
            // Use RawUrl to support FriendlyUrls (extensionless routes)
            string url = (Request.RawUrl ?? string.Empty).ToLowerInvariant();
            ClearActive();

            if (url == "/" || url.Contains("default.aspx") || url.EndsWith("/default"))
            {
                AddActiveBoth(lnkHome, lnkHomeM);
                return;
            }

            if (url.Contains("propertylist.aspx") || url.Contains("/properties"))
            {
                AddActiveBoth(lnkProperties, lnkPropertiesM);
                return;
            }

            if (url.Contains("about.aspx") || url.EndsWith("/about"))
            {
                AddActiveBoth(lnkAbout, lnkAboutM);
                return;
            }

            if (url.Contains("contact.aspx") || url.EndsWith("/contact"))
            {
                AddActiveBoth(lnkContact, lnkContactM);
                return;
            }
        }

        private void AddActive(System.Web.UI.HtmlControls.HtmlAnchor anchor)
        {
            if (anchor == null) return;
            var cls = anchor.Attributes["class"] ?? string.Empty;
            if (!cls.Contains("active"))
            {
                anchor.Attributes["class"] = (cls + " active").Trim();
            }
        }

        private void AddActiveBoth(System.Web.UI.HtmlControls.HtmlAnchor desktop, System.Web.UI.HtmlControls.HtmlAnchor mobile)
        {
            AddActive(desktop);
            AddActive(mobile);
        }

        private void ClearActive()
        {
            if (lnkHome != null) lnkHome.Attributes["class"] = (lnkHome.Attributes["class"] ?? string.Empty).Replace("active", string.Empty).Trim();
            if (lnkProperties != null) lnkProperties.Attributes["class"] = (lnkProperties.Attributes["class"] ?? string.Empty).Replace("active", string.Empty).Trim();
            if (lnkAbout != null) lnkAbout.Attributes["class"] = (lnkAbout.Attributes["class"] ?? string.Empty).Replace("active", string.Empty).Trim();
            if (lnkContact != null) lnkContact.Attributes["class"] = (lnkContact.Attributes["class"] ?? string.Empty).Replace("active", string.Empty).Trim();

            if (lnkHomeM != null) lnkHomeM.Attributes["class"] = (lnkHomeM.Attributes["class"] ?? string.Empty).Replace("active", string.Empty).Trim();
            if (lnkPropertiesM != null) lnkPropertiesM.Attributes["class"] = (lnkPropertiesM.Attributes["class"] ?? string.Empty).Replace("active", string.Empty).Trim();
            if (lnkAboutM != null) lnkAboutM.Attributes["class"] = (lnkAboutM.Attributes["class"] ?? string.Empty).Replace("active", string.Empty).Trim();
            if (lnkContactM != null) lnkContactM.Attributes["class"] = (lnkContactM.Attributes["class"] ?? string.Empty).Replace("active", string.Empty).Trim();
        }
    }
}