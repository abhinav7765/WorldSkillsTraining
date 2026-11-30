using System;
using System.Collections.Generic;
using Microsoft.EntityFrameworkCore;

namespace MovieTheatreBooking.Models;

public partial class AppDbContext : DbContext
{
    public AppDbContext()
    {
    }

    public AppDbContext(DbContextOptions<AppDbContext> options)
        : base(options)
    {
    }

    public virtual DbSet<Movie> Movies { get; set; }

    public virtual DbSet<Seat> Seats { get; set; }

    public virtual DbSet<Show> Shows { get; set; }

    public virtual DbSet<Theatre> Theatres { get; set; }

    public virtual DbSet<Ticket> Tickets { get; set; }

    public virtual DbSet<TicketSeat> TicketSeats { get; set; }

    protected override void OnConfiguring(DbContextOptionsBuilder optionsBuilder)
#warning To protect potentially sensitive information in your connection string, you should move it out of source code. You can avoid scaffolding the connection string by using the Name= syntax to read it from configuration - see https://go.microsoft.com/fwlink/?linkid=2131148. For more guidance on storing connection strings, see https://go.microsoft.com/fwlink/?LinkId=723263.
        => optionsBuilder.UseSqlServer("Data Source=localhost;Initial Catalog=MovieBooking;Integrated Security=True;TrustServerCertificate=True;");

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<Movie>(entity =>
        {
            entity.Property(e => e.Description)
                .HasMaxLength(100)
                .IsFixedLength();
            entity.Property(e => e.MovieName)
                .HasMaxLength(50)
                .IsFixedLength();
            entity.Property(e => e.MovieRating)
                .HasMaxLength(20)
                .IsFixedLength();
        });

        modelBuilder.Entity<Seat>(entity =>
        {
            entity.Property(e => e.SeatId).ValueGeneratedNever();
            entity.Property(e => e.Category)
                .HasMaxLength(20)
                .IsFixedLength();
            entity.Property(e => e.SeatNumber)
                .HasMaxLength(10)
                .IsFixedLength();

            entity.HasOne(d => d.Theatre).WithMany(p => p.Seats)
                .HasForeignKey(d => d.TheatreId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK_Seats_Theatres");
        });

        modelBuilder.Entity<Show>(entity =>
        {
            entity.Property(e => e.ShowTime).HasColumnType("datetime");

            entity.HasOne(d => d.Movie).WithMany(p => p.Shows)
                .HasForeignKey(d => d.MovieId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK_Shows_Movies");

            entity.HasOne(d => d.Theatre).WithMany(p => p.Shows)
                .HasForeignKey(d => d.TheatreId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK_Shows_Theatres");
        });

        modelBuilder.Entity<Theatre>(entity =>
        {
            entity.Property(e => e.Location)
                .HasMaxLength(50)
                .IsFixedLength();
            entity.Property(e => e.TheatreName)
                .HasMaxLength(50)
                .IsFixedLength();
        });

        modelBuilder.Entity<Ticket>(entity =>
        {
            entity.Property(e => e.Name)
                .HasMaxLength(50)
                .IsFixedLength();

            entity.HasOne(d => d.Show).WithMany(p => p.Tickets)
                .HasForeignKey(d => d.ShowId)
                .HasConstraintName("FK_Tickets_Shows");
        });

        modelBuilder.Entity<TicketSeat>(entity =>
        {
            entity.HasKey(e => e.TicketSeatsId);

            entity.HasOne(d => d.Seat).WithMany(p => p.TicketSeats)
                .HasForeignKey(d => d.SeatId)
                .HasConstraintName("FK_TicketSeats_Seats");

            entity.HasOne(d => d.Ticket).WithMany(p => p.TicketSeats)
                .HasForeignKey(d => d.TicketId)
                .HasConstraintName("FK_TicketSeats_Tickets");
        });

        OnModelCreatingPartial(modelBuilder);
    }

    partial void OnModelCreatingPartial(ModelBuilder modelBuilder);
}
