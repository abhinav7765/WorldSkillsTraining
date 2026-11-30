using System;
using System.Collections.Generic;

namespace MovieTheatreBooking.Models;

public partial class Seat
{
    public int SeatId { get; set; }

    public string SeatNumber { get; set; } = null!;

    public string Category { get; set; } = null!;

    public int TheatreId { get; set; }

    public double Price { get; set; }

    public virtual Theatre Theatre { get; set; } = null!;

    public virtual ICollection<TicketSeat> TicketSeats { get; set; } = new List<TicketSeat>();
}
