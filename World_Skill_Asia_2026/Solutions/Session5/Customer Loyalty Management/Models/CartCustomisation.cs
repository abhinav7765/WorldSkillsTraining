using System;
using System.Collections.Generic;

namespace Customer_Loyalty_Management.Models;

public partial class CartCustomisation
{
    public int Id { get; set; }

    public int CartId { get; set; }

    public int? CustomisationId { get; set; }

    public int? Quantity { get; set; }

    public double? Price { get; set; }

    public virtual ShoppingCart Cart { get; set; } = null!;

    public virtual OrderCustomisation? Customisation { get; set; }
}
