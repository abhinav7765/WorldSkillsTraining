using System;
using System.Collections.Generic;

namespace Customer_Loyalty_Management.Models;

public partial class LuckyDrawPrizeCarType
{
    public int PrizeCarId { get; set; }

    public int CampaignId { get; set; }

    public Guid CarTypeId { get; set; }

    public decimal WinningProbability { get; set; }

    public int? RemainingQuantity { get; set; }

    public virtual LuckyDrawCampaign Campaign { get; set; } = null!;

    public virtual CarType CarType { get; set; } = null!;
}
