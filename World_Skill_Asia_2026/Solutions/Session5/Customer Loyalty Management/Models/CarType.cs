using System;
using System.Collections.Generic;

namespace Customer_Loyalty_Management.Models;

public partial class CarType
{
    public Guid CarTypeId { get; set; }

    public string Code { get; set; } = null!;

    public string Name { get; set; } = null!;

    public string Description { get; set; } = null!;

    public decimal Price { get; set; }

    public virtual ICollection<CarLimitedOption> CarLimitedOptions { get; set; } = new List<CarLimitedOption>();

    public virtual ICollection<LuckyDrawPrizeCarType> LuckyDrawPrizeCarTypes { get; set; } = new List<LuckyDrawPrizeCarType>();
}
