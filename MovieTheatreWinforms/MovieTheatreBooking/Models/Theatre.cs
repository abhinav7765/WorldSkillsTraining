using System;
using System.Collections.Generic;

namespace MovieTheatreBooking.Models;

public partial class Theatre
{
    public int TheatreId { get; set; }

    public string TheatreName { get; set; } = null!;

    public string Location { get; set; } = null!;

    public virtual ICollection<Seat> Seats { get; set; } = new List<Seat>();

    public virtual ICollection<Show> Shows { get; set; } = new List<Show>();
}
