using System;
using System.Collections.Generic;

namespace Customer_Loyalty_Management.Models;

public partial class Product
{
    public Guid ProductId { get; set; }

    public string ProductName { get; set; } = null!;

    public string Category { get; set; } = null!;

    public decimal Price { get; set; }

    public decimal Cost { get; set; }

    public string? Description { get; set; }

    public bool Seasonal { get; set; }

    public bool Active { get; set; }

    public DateOnly IntroducedDate { get; set; }

    public string? Ingredients { get; set; }

    public bool? IsFav { get; set; }

    public virtual ICollection<OrderItem> OrderItems { get; set; } = new List<OrderItem>();

    public virtual ICollection<ShoppingCart> ShoppingCarts { get; set; } = new List<ShoppingCart>();
}
