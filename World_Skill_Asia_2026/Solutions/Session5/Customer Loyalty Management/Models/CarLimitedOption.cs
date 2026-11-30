using System;
using System.Collections.Generic;

namespace Customer_Loyalty_Management.Models;

public partial class CarLimitedOption
{
    public Guid CarLimitedOptionId { get; set; }

    public Guid CarTypeId { get; set; }

    public Guid EquipmentId { get; set; }

    public virtual CarType CarType { get; set; } = null!;

    public virtual Equipment Equipment { get; set; } = null!;
}
