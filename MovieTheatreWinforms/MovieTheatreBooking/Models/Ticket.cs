using System;
using System.Collections.Generic;

namespace MovieTheatreBooking.Models;

public partial class Ticket
{
    public int TicketId { get; set; }

    public string Name { get; set; } = null!;

    public int? Age { get; set; }

    public int? ShowId { get; set; }

    public virtual Show? Show { get; set; }

    public virtual ICollection<TicketSeat> TicketSeats { get; set; } = new List<TicketSeat>();
}
