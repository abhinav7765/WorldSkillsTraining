using System;
using System.Collections.Generic;

namespace WebApi.Models;

public partial class DeliveryJob
{
    public Guid TaskId { get; set; }

    public Guid DriverId { get; set; }

    public Guid VehicleId { get; set; }

    public Guid DepartureStoreId { get; set; }

    public Guid DestinationStoreId { get; set; }

    public string JobName { get; set; } = null!;

    public DateTime? ActualStartDateTime { get; set; }

    public DateTime? ActualEndDateTime { get; set; }

    public byte TaskStatus { get; set; }

    public virtual Store DepartureStore { get; set; } = null!;

    public virtual Store DestinationStore { get; set; } = null!;

    public virtual ICollection<LocationTrack> LocationTracks { get; set; } = new List<LocationTrack>();
}
