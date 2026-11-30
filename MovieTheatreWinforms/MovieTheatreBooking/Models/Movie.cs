using System;
using System.Collections.Generic;

namespace MovieTheatreBooking.Models;

public partial class Movie
{
    public int MovieId { get; set; }

    public string MovieName { get; set; } = null!;

    public string MovieRating { get; set; } = null!;

    public string? Description { get; set; }

    public virtual ICollection<Show> Shows { get; set; } = new List<Show>();
}
