using System;
using System.Collections.Generic;

namespace Customer_Loyalty_Management.Models;

public partial class Equipment
{
    public Guid EquipmentId { get; set; }

    public string Name { get; set; } = null!;

    public string Description { get; set; } = null!;

    public decimal Price { get; set; }

    public int Type { get; set; }

    public virtual ICollection<CarLimitedOption> CarLimitedOptions { get; set; } = new List<CarLimitedOption>();
}
