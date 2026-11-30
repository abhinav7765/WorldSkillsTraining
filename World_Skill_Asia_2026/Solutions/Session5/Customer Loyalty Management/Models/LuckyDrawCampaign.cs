using System;
using System.Collections.Generic;

namespace Customer_Loyalty_Management.Models;

public partial class LuckyDrawCampaign
{
    public int CampaignId { get; set; }

    public string CampaignName { get; set; } = null!;

    public decimal AmountPerDraw { get; set; }

    public DateOnly StartDate { get; set; }

    public DateOnly EndDate { get; set; }

    public bool IsActive { get; set; }

    public virtual ICollection<LuckyDrawPrizeCarType> LuckyDrawPrizeCarTypes { get; set; } = new List<LuckyDrawPrizeCarType>();
}
