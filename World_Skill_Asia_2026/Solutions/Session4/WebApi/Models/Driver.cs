using System;
using System.Collections.Generic;

namespace WebApi.Models;

public partial class Driver
{
    public Guid DriverId { get; set; }

    public string Username { get; set; } = null!;

    public string Password { get; set; } = null!;

    public string FirstName { get; set; } = null!;

    public string LastName { get; set; } = null!;

    public string? PhoneNumber { get; set; }

    public string? Email { get; set; }

    public string LicenseNumber { get; set; } = null!;

    public DateOnly? LicenseExpiryDate { get; set; }

    public byte Status { get; set; }

    public DateOnly HireDate { get; set; }

    public string? VehicleTagNumber { get; set; }

    public virtual Vehicle? VehicleTagNumberNavigation { get; set; }
}
