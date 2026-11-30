using System;
using System.Collections.Generic;

namespace Customer_Loyalty_Management.Models;

public partial class LoyaltyProgram
{
    public Guid AccountId { get; set; }

    public int Points { get; set; }

    public int MembershipTier { get; set; }

    public virtual Account Account { get; set; } = null!;
}
