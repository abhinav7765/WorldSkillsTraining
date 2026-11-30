using System;
using System.Collections.Generic;
using Microsoft.EntityFrameworkCore;

namespace WebApi.Models;

public partial class AppDbContext : DbContext
{
    public AppDbContext()
    {
    }

    public AppDbContext(DbContextOptions<AppDbContext> options)
        : base(options)
    {
    }

    public virtual DbSet<Account> Accounts { get; set; }

    public virtual DbSet<CarLimitedOption> CarLimitedOptions { get; set; }

    public virtual DbSet<CarType> CarTypes { get; set; }

    public virtual DbSet<CartCustomisation> CartCustomisations { get; set; }

    public virtual DbSet<DeliveryJob> DeliveryJobs { get; set; }

    public virtual DbSet<Driver> Drivers { get; set; }

    public virtual DbSet<Equipment> Equipment { get; set; }

    public virtual DbSet<LocationTrack> LocationTracks { get; set; }

    public virtual DbSet<LoyaltyProgram> LoyaltyPrograms { get; set; }

    public virtual DbSet<LuckyDrawCampaign> LuckyDrawCampaigns { get; set; }

    public virtual DbSet<LuckyDrawPrizeCarType> LuckyDrawPrizeCarTypes { get; set; }

    public virtual DbSet<Order> Orders { get; set; }

    public virtual DbSet<OrderCustomisation> OrderCustomisations { get; set; }

    public virtual DbSet<OrderItem> OrderItems { get; set; }

    public virtual DbSet<Product> Products { get; set; }

    public virtual DbSet<Promotion> Promotions { get; set; }

    public virtual DbSet<QuantityBasedRuleDetail> QuantityBasedRuleDetails { get; set; }

    public virtual DbSet<ShoppingCart> ShoppingCarts { get; set; }

    public virtual DbSet<Store> Stores { get; set; }

    public virtual DbSet<Vehicle> Vehicles { get; set; }

    protected override void OnConfiguring(DbContextOptionsBuilder optionsBuilder)
#warning To protect potentially sensitive information in your connection string, you should move it out of source code. You can avoid scaffolding the connection string by using the Name= syntax to read it from configuration - see https://go.microsoft.com/fwlink/?linkid=2131148. For more guidance on storing connection strings, see https://go.microsoft.com/fwlink/?LinkId=723263.
        => optionsBuilder.UseSqlServer("Data Source=localhost;Initial Catalog=BelleCroissantLyonnais;Integrated Security=True;TrustServerCertificate=True;");

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<Account>(entity =>
        {
            entity.ToTable("Account");

            entity.HasIndex(e => e.Email, "UQ_Account_Email").IsUnique();

            entity.Property(e => e.AccountId).ValueGeneratedNever();
            entity.Property(e => e.Email).HasMaxLength(100);
            entity.Property(e => e.FirstName).HasMaxLength(50);
            entity.Property(e => e.Gender).HasMaxLength(1);
            entity.Property(e => e.LastName).HasMaxLength(50);
            entity.Property(e => e.MembershipStatus).HasDefaultValue((byte)1, "DF_Account_MembershipStatus");
            entity.Property(e => e.Password)
                .HasMaxLength(64)
                .IsUnicode(false);
            entity.Property(e => e.PhoneNumber).HasMaxLength(48);
        });

        modelBuilder.Entity<CarLimitedOption>(entity =>
        {
            entity.HasKey(e => e.CarLimitedOptionId).IsClustered(false);

            entity.ToTable("CarLimitedOption");

            entity.Property(e => e.CarLimitedOptionId).HasDefaultValueSql("(newid())", "DF_CarLimitedOption_CarLimitedOptionId");

            entity.HasOne(d => d.CarType).WithMany(p => p.CarLimitedOptions)
                .HasForeignKey(d => d.CarTypeId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK_CarLimitedOption_CarType");

            entity.HasOne(d => d.Equipment).WithMany(p => p.CarLimitedOptions)
                .HasForeignKey(d => d.EquipmentId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK_CarLimitedOption_Equipment");
        });

        modelBuilder.Entity<CarType>(entity =>
        {
            entity.HasKey(e => e.CarTypeId).IsClustered(false);

            entity.ToTable("CarType");

            entity.Property(e => e.CarTypeId).HasDefaultValueSql("(newid())", "DF_CarType_CarTypeId");
            entity.Property(e => e.Code).HasMaxLength(255);
            entity.Property(e => e.Description).HasMaxLength(511);
            entity.Property(e => e.Name).HasMaxLength(255);
            entity.Property(e => e.Price).HasColumnType("decimal(18, 4)");
        });

        modelBuilder.Entity<CartCustomisation>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("PK__CartCust__3214EC0753CE2ACB");

            entity.ToTable("CartCustomisation");

            entity.HasOne(d => d.Cart).WithMany(p => p.CartCustomisations)
                .HasForeignKey(d => d.CartId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__CartCusto__CartI__7D439ABD");

            entity.HasOne(d => d.Customisation).WithMany(p => p.CartCustomisations)
                .HasForeignKey(d => d.CustomisationId)
                .HasConstraintName("FK_CartCustomisation_CartCustomisation");
        });

        modelBuilder.Entity<DeliveryJob>(entity =>
        {
            entity.HasKey(e => e.TaskId).HasName("PK__Delivery__7C6949B17E317BB9");

            entity.ToTable("DeliveryJob");

            entity.Property(e => e.TaskId).ValueGeneratedNever();
            entity.Property(e => e.ActualEndDateTime).HasColumnType("datetime");
            entity.Property(e => e.ActualStartDateTime).HasColumnType("datetime");
            entity.Property(e => e.JobName).HasMaxLength(60);

            entity.HasOne(d => d.DepartureStore).WithMany(p => p.DeliveryJobDepartureStores)
                .HasForeignKey(d => d.DepartureStoreId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK_DeliveryJob_Store");

            entity.HasOne(d => d.DestinationStore).WithMany(p => p.DeliveryJobDestinationStores)
                .HasForeignKey(d => d.DestinationStoreId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK_DeliveryJob_Store1");
        });

        modelBuilder.Entity<Driver>(entity =>
        {
            entity.ToTable("Driver");

            entity.HasIndex(e => e.VehicleTagNumber, "IX_Driver_VehicleTagNumber");

            entity.HasIndex(e => e.LicenseNumber, "UQ_Driver_LicenseNumber").IsUnique();

            entity.HasIndex(e => e.Username, "UQ_Driver_Username").IsUnique();

            entity.Property(e => e.DriverId).HasDefaultValueSql("(newid())", "DF_Driver_DriverId");
            entity.Property(e => e.Email).HasMaxLength(100);
            entity.Property(e => e.FirstName).HasMaxLength(50);
            entity.Property(e => e.LastName).HasMaxLength(50);
            entity.Property(e => e.LicenseNumber)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.Password)
                .HasMaxLength(64)
                .IsUnicode(false);
            entity.Property(e => e.PhoneNumber).HasMaxLength(20);
            entity.Property(e => e.Status).HasDefaultValue((byte)1, "DF_Driver_Status");
            entity.Property(e => e.Username)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.VehicleTagNumber)
                .HasMaxLength(20)
                .IsUnicode(false);

            entity.HasOne(d => d.VehicleTagNumberNavigation).WithMany(p => p.Drivers)
                .HasPrincipalKey(p => p.TagNumber)
                .HasForeignKey(d => d.VehicleTagNumber)
                .HasConstraintName("FK_Driver_Vehicle");
        });

        modelBuilder.Entity<Equipment>(entity =>
        {
            entity.HasKey(e => e.EquipmentId).IsClustered(false);

            entity.Property(e => e.EquipmentId).HasDefaultValueSql("(newid())", "DF_Equipment_EquipmentId");
            entity.Property(e => e.Description).HasMaxLength(511);
            entity.Property(e => e.Name).HasMaxLength(255);
            entity.Property(e => e.Price).HasColumnType("decimal(18, 4)");
        });

        modelBuilder.Entity<LocationTrack>(entity =>
        {
            entity.HasKey(e => e.TrackId);

            entity.ToTable("LocationTrack");

            entity.Property(e => e.TrackId).ValueGeneratedNever();
            entity.Property(e => e.Latitude).HasColumnType("numeric(10, 7)");
            entity.Property(e => e.Longitude).HasColumnType("numeric(10, 7)");
            entity.Property(e => e.Timestamp).HasColumnType("datetime");

            entity.HasOne(d => d.Task).WithMany(p => p.LocationTracks)
                .HasForeignKey(d => d.TaskId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK_LocationTrack_DeliveryJob");
        });

        modelBuilder.Entity<LoyaltyProgram>(entity =>
        {
            entity.HasKey(e => e.AccountId).HasName("PK__LoyaltyP__349DA5A6DB06D282");

            entity.ToTable("LoyaltyProgram");

            entity.Property(e => e.AccountId).ValueGeneratedNever();
            entity.Property(e => e.MembershipTier).HasDefaultValue(1);

            entity.HasOne(d => d.Account).WithOne(p => p.LoyaltyProgram)
                .HasForeignKey<LoyaltyProgram>(d => d.AccountId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK_LoyaltyProgram_Account");
        });

        modelBuilder.Entity<LuckyDrawCampaign>(entity =>
        {
            entity.HasKey(e => e.CampaignId).HasName("PK__LuckyDra__3F5E8A9990AA20F3");

            entity.ToTable("LuckyDrawCampaign");

            entity.Property(e => e.AmountPerDraw).HasColumnType("decimal(10, 2)");
            entity.Property(e => e.CampaignName).HasMaxLength(100);
            entity.Property(e => e.IsActive).HasDefaultValue(true);
        });

        modelBuilder.Entity<LuckyDrawPrizeCarType>(entity =>
        {
            entity.HasKey(e => e.PrizeCarId).HasName("PK__LuckyDra__BCB819FE70102FD7");

            entity.Property(e => e.WinningProbability).HasColumnType("decimal(5, 4)");

            entity.HasOne(d => d.Campaign).WithMany(p => p.LuckyDrawPrizeCarTypes)
                .HasForeignKey(d => d.CampaignId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK_LuckyDrawPrizeCarTypes_Campaign");

            entity.HasOne(d => d.CarType).WithMany(p => p.LuckyDrawPrizeCarTypes)
                .HasForeignKey(d => d.CarTypeId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK_LuckyDrawPrizeCarTypes_CarType");
        });

        modelBuilder.Entity<Order>(entity =>
        {
            entity.ToTable("Order");

            entity.HasIndex(e => e.OrderNumber, "UQ_Order_OrderNumber").IsUnique();

            entity.Property(e => e.OrderId).ValueGeneratedNever();
            entity.Property(e => e.DiscountAmount).HasColumnType("decimal(10, 2)");
            entity.Property(e => e.OrderNumber)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.PaymentMethod).HasMaxLength(50);
            entity.Property(e => e.TotalAmount).HasColumnType("decimal(10, 2)");

            entity.HasOne(d => d.Account).WithMany(p => p.Orders)
                .HasForeignKey(d => d.AccountId)
                .HasConstraintName("FK_Order_Account");

            entity.HasOne(d => d.Store).WithMany(p => p.Orders)
                .HasForeignKey(d => d.StoreId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK_Order_Store");
        });

        modelBuilder.Entity<OrderCustomisation>(entity =>
        {
            entity.ToTable("OrderCustomisation");

            entity.Property(e => e.AdditionalCost).HasColumnType("decimal(10, 2)");
            entity.Property(e => e.ApplicableCategories).HasMaxLength(50);
            entity.Property(e => e.CustomizationOption).HasMaxLength(50);
            entity.Property(e => e.CustomizationType).HasMaxLength(50);
            entity.Property(e => e.PrerequisiteOption).HasMaxLength(50);
        });

        modelBuilder.Entity<OrderItem>(entity =>
        {
            entity.HasKey(e => new { e.OrderId, e.ProductId });

            entity.ToTable("OrderItem");

            entity.Property(e => e.Price).HasColumnType("decimal(10, 2)");

            entity.HasOne(d => d.Order).WithMany(p => p.OrderItems)
                .HasForeignKey(d => d.OrderId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK_OrderItem_Order");

            entity.HasOne(d => d.Product).WithMany(p => p.OrderItems)
                .HasForeignKey(d => d.ProductId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK_OrderItem_Product");
        });

        modelBuilder.Entity<Product>(entity =>
        {
            entity.ToTable("Product");

            entity.Property(e => e.ProductId).HasDefaultValueSql("(newid())", "DF_Product_ProductId");
            entity.Property(e => e.Category).HasMaxLength(50);
            entity.Property(e => e.Cost).HasColumnType("decimal(10, 2)");
            entity.Property(e => e.Price).HasColumnType("decimal(10, 2)");
            entity.Property(e => e.ProductName).HasMaxLength(100);
        });

        modelBuilder.Entity<Promotion>(entity =>
        {
            entity.HasKey(e => e.PromotionId).HasName("PK__Promotio__52C42FCF608424FD");

            entity.Property(e => e.DiscountType).HasMaxLength(20);
            entity.Property(e => e.DiscountValue).HasColumnType("decimal(10, 2)");
            entity.Property(e => e.MinimumOrderValue).HasColumnType("decimal(10, 2)");
            entity.Property(e => e.PromotionName).HasMaxLength(100);
        });

        modelBuilder.Entity<QuantityBasedRuleDetail>(entity =>
        {
            entity.HasKey(e => e.RuleId).HasName("PK__Quantity__110458E25C22BAA5");

            entity.Property(e => e.DiscountValue).HasColumnType("decimal(10, 2)");

            entity.HasOne(d => d.Promotion).WithMany(p => p.QuantityBasedRuleDetails)
                .HasForeignKey(d => d.PromotionId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK_QuantityBasedRuleDetails_Promotions");
        });

        modelBuilder.Entity<ShoppingCart>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("PK__Shopping__3214EC0784EAB6C1");

            entity.ToTable("ShoppingCart");

            entity.HasOne(d => d.Order).WithMany(p => p.ShoppingCarts)
                .HasForeignKey(d => d.OrderId)
                .HasConstraintName("FK_ShoppingCart_Order");

            entity.HasOne(d => d.Product).WithMany(p => p.ShoppingCarts)
                .HasForeignKey(d => d.ProductId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__ShoppingC__Produ__7A672E12");

            entity.HasOne(d => d.User).WithMany(p => p.ShoppingCarts)
                .HasForeignKey(d => d.UserId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__ShoppingC__UserI__797309D9");
        });

        modelBuilder.Entity<Store>(entity =>
        {
            entity.ToTable("Store");

            entity.HasIndex(e => e.DisplayName, "UQ_Store_DisplayName").IsUnique();

            entity.HasIndex(e => new { e.Latitude, e.Longitude }, "UQ_Store_LatLon").IsUnique();

            entity.Property(e => e.StoreId).ValueGeneratedNever();
            entity.Property(e => e.DisplayName).HasMaxLength(128);
            entity.Property(e => e.Latitude).HasColumnType("numeric(10, 7)");
            entity.Property(e => e.Longitude).HasColumnType("numeric(10, 7)");
        });

        modelBuilder.Entity<Vehicle>(entity =>
        {
            entity.ToTable("Vehicle");

            entity.HasIndex(e => e.TagNumber, "UQ_Vehicle_TagNumber").IsUnique();

            entity.Property(e => e.VehicleId).HasDefaultValueSql("(newid())", "DF_Vehicle_VehicleId");
            entity.Property(e => e.Capacity).HasColumnType("decimal(10, 2)");
            entity.Property(e => e.Manufacturer).HasMaxLength(50);
            entity.Property(e => e.Mileage).HasColumnType("decimal(10, 2)");
            entity.Property(e => e.Model).HasMaxLength(50);
            entity.Property(e => e.Status).HasDefaultValue((byte)1, "DF_Vehicle_Status");
            entity.Property(e => e.TagNumber)
                .HasMaxLength(20)
                .IsUnicode(false);
        });

        OnModelCreatingPartial(modelBuilder);
    }

    partial void OnModelCreatingPartial(ModelBuilder modelBuilder);
}
