using System;
using System.Collections.Generic;

namespace Customer_Loyalty_Management.Models;

public partial class OrderCustomisation
{
    public int OrderCustomisationId { get; set; }

    public string? CustomizationType { get; set; }

    public string? CustomizationOption { get; set; }

    public decimal? AdditionalCost { get; set; }

    public string? PrerequisiteOption { get; set; }

    public int? MaxQuantity { get; set; }

    public string? ApplicableCategories { get; set; }

    public virtual ICollection<CartCustomisation> CartCustomisations { get; set; } = new List<CartCustomisation>();
}
