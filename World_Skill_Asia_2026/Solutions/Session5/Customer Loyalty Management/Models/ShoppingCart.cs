using System;
using System.Collections.Generic;

namespace Customer_Loyalty_Management.Models;

public partial class ShoppingCart
{
    public int Id { get; set; }

    public Guid UserId { get; set; }

    public Guid ProductId { get; set; }

    public int Quantity { get; set; }

    public double? Price { get; set; }

    public bool? IsCheckedOutDone { get; set; }

    public Guid? OrderId { get; set; }

    public virtual ICollection<CartCustomisation> CartCustomisations { get; set; } = new List<CartCustomisation>();

    public virtual Order? Order { get; set; }

    public virtual Product Product { get; set; } = null!;

    public virtual Account User { get; set; } = null!;
}
