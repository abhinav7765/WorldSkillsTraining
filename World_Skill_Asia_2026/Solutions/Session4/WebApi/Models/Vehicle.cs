using System;
using System.Collections.Generic;

namespace WebApi.Models;

public partial class Vehicle
{
    public Guid VehicleId { get; set; }

    public string TagNumber { get; set; } = null!;

    public string Model { get; set; } = null!;

    public string? Manufacturer { get; set; }

    public int? Year { get; set; }

    public decimal? Capacity { get; set; }

    public byte Status { get; set; }

    public DateOnly? LastMaintenanceDate { get; set; }

    public DateOnly? PurchaseDate { get; set; }

    public decimal? Mileage { get; set; }

    public virtual ICollection<Driver> Drivers { get; set; } = new List<Driver>();
}
