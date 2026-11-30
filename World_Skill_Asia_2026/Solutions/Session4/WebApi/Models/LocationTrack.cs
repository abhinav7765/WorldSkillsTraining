using System;
using System.Collections.Generic;

namespace WebApi.Models;

public partial class LocationTrack
{
    public Guid TrackId { get; set; }

    public Guid TaskId { get; set; }

    public decimal Latitude { get; set; }

    public decimal Longitude { get; set; }

    public DateTime Timestamp { get; set; }

    public virtual DeliveryJob Task { get; set; } = null!;
}
