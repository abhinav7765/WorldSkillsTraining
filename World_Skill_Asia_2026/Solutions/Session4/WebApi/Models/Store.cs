using System;
using System.Collections.Generic;

namespace WebApi.Models;

public partial class Store
{
    public Guid StoreId { get; set; }

    public string DisplayName { get; set; } = null!;

    public byte ChannelType { get; set; }

    public decimal? Latitude { get; set; }

    public decimal? Longitude { get; set; }

    public virtual ICollection<DeliveryJob> DeliveryJobDepartureStores { get; set; } = new List<DeliveryJob>();

    public virtual ICollection<DeliveryJob> DeliveryJobDestinationStores { get; set; } = new List<DeliveryJob>();

    public virtual ICollection<Order> Orders { get; set; } = new List<Order>();
}
