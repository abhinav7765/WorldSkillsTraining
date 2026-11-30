using System;
using System.Collections.Generic;
using Microsoft.EntityFrameworkCore;

namespace ChatsAPI.Models;

public partial class AppDbContext : DbContext
{
    public AppDbContext()
    {
    }

    public AppDbContext(DbContextOptions<AppDbContext> options)
        : base(options)
    {
    }

    public virtual DbSet<Chat> Chats { get; set; }

    public virtual DbSet<Movie> Movies { get; set; }

    public virtual DbSet<Seat> Seats { get; set; }

    public virtual DbSet<Show> Shows { get; set; }

    public virtual DbSet<Theatre> Theatres { get; set; }

    public virtual DbSet<Ticket> Tickets { get; set; }

    public virtual DbSet<TicketSeat> TicketSeats { get; set; }

    public virtual DbSet<User> Users { get; set; }

    protected override void OnConfiguring(DbContextOptionsBuilder optionsBuilder)
#warning To protect potentially sensitive information in your connection string, you should move it out of source code. You can avoid scaffolding the connection string by using the Name= syntax to read it from configuration - see https://go.microsoft.com/fwlink/?linkid=2131148. For more guidance on storing connection strings, see https://go.microsoft.com/fwlink/?LinkId=723263.
        => optionsBuilder.UseSqlServer("server=localhost;database=MovieBooking;Integrated Security=true;TrustServerCertificate=true;");

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<Chat>(entity =>
        {
            entity.HasKey(e => e.ChatId).HasName("PK__Chats__A9FBE7C62F17A745");

            entity.Property(e => e.IsRead).HasDefaultValue(false);
            entity.Property(e => e.Message).HasMaxLength(500);
            entity.Property(e => e.SentAt)
                .HasDefaultValueSql("(getdate())")
                .HasColumnType("datetime");

            entity.HasOne(d => d.Receiver).WithMany(p => p.ChatReceivers)
                .HasForeignKey(d => d.ReceiverId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK_Chats_Receiver");

            entity.HasOne(d => d.Sender).WithMany(p => p.ChatSenders)
                .HasForeignKey(d => d.SenderId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK_Chats_Sender");
        });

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

        modelBuilder.Entity<User>(entity =>
        {
            entity.HasKey(e => e.UserId).HasName("PK__Users__1788CC4C531C1346");

            entity.HasIndex(e => e.Username, "UQ__Users__536C85E4523FB31A").IsUnique();

            entity.Property(e => e.CreatedAt)
                .HasDefaultValueSql("(getdate())")
                .HasColumnType("datetime");
            entity.Property(e => e.DisplayName).HasMaxLength(100);
            entity.Property(e => e.Password)
                .HasMaxLength(30)
                .IsFixedLength();
            entity.Property(e => e.Username).HasMaxLength(50);
        });

        OnModelCreatingPartial(modelBuilder);
    }

    partial void OnModelCreatingPartial(ModelBuilder modelBuilder);
}
