using System;
using System.Collections.Generic;

namespace MovieTheatreBooking.Models;

public partial class TicketSeat
{
    public int TicketSeatsId { get; set; }

    public int? TicketId { get; set; }

    public int? SeatId { get; set; }

    public virtual Seat? Seat { get; set; }

    public virtual Ticket? Ticket { get; set; }
}
