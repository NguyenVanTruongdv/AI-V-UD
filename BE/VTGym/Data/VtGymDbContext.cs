using System;
using System.Collections.Generic;
using Microsoft.EntityFrameworkCore;
using Pomelo.EntityFrameworkCore.MySql.Scaffolding.Internal;

namespace VTGym.Models;

public partial class VtGymDbContext : DbContext
{
    public VtGymDbContext()
    {
    }

    public VtGymDbContext(DbContextOptions<VtGymDbContext> options)
        : base(options)
    {
    }

    public virtual DbSet<Branch> Branches { get; set; }

    public virtual DbSet<Equipment> Equipment { get; set; }

    public virtual DbSet<Equipmentmaintenance> Equipmentmaintenances { get; set; }

    public virtual DbSet<Facecheckin> Facecheckins { get; set; }

    public virtual DbSet<Facedevice> Facedevices { get; set; }

    public virtual DbSet<Incidentassignment> Incidentassignments { get; set; }

    public virtual DbSet<Incidentimage> Incidentimages { get; set; }

    public virtual DbSet<Incidentreport> Incidentreports { get; set; }

    public virtual DbSet<Incidentstatushistory> Incidentstatushistories { get; set; }

    public virtual DbSet<Member> Members { get; set; }

    public virtual DbSet<Membershippackage> Membershippackages { get; set; }

    public virtual DbSet<Membersubscription> Membersubscriptions { get; set; }

    public virtual DbSet<Paymenttransaction> Paymenttransactions { get; set; }

    public virtual DbSet<Staff> Staff { get; set; }

   
    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder
            .UseCollation("utf8mb4_0900_ai_ci")
            .HasCharSet("utf8mb4");

        modelBuilder.Entity<Branch>(entity =>
        {
            entity.HasKey(e => e.BranchId).HasName("PRIMARY");

            entity.ToTable("branches");

            entity.Property(e => e.BranchId).HasColumnName("BranchID");
            entity.Property(e => e.Address).HasMaxLength(255);
            entity.Property(e => e.BranchName).HasMaxLength(100);
            entity.Property(e => e.CreatedAt)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnType("datetime");
            entity.Property(e => e.Phone).HasMaxLength(20);
        });

        modelBuilder.Entity<Equipment>(entity =>
        {
            entity.HasKey(e => e.EquipmentId).HasName("PRIMARY");

            entity.ToTable("equipment");

            entity.HasIndex(e => e.BranchId, "BranchID");

            entity.Property(e => e.EquipmentId).HasColumnName("EquipmentID");
            entity.Property(e => e.BranchId).HasColumnName("BranchID");
            entity.Property(e => e.EquipmentName).HasMaxLength(100);
            entity.Property(e => e.Status).HasMaxLength(50);
        });

        modelBuilder.Entity<Equipmentmaintenance>(entity =>
        {
            entity.HasKey(e => e.MaintenanceId).HasName("PRIMARY");

            entity.ToTable("equipmentmaintenance");

            entity.HasIndex(e => e.EquipmentId, "EquipmentID");

            entity.Property(e => e.MaintenanceId).HasColumnName("MaintenanceID");
            entity.Property(e => e.Cost).HasPrecision(10, 2);
            entity.Property(e => e.Description).HasColumnType("text");
            entity.Property(e => e.EquipmentId).HasColumnName("EquipmentID");
        });

        modelBuilder.Entity<Facecheckin>(entity =>
        {
            entity.HasKey(e => e.CheckinId).HasName("PRIMARY");

            entity.ToTable("facecheckins");

            entity.HasIndex(e => e.DeviceId, "DeviceID");

            entity.HasIndex(e => e.Phone, "Phone");

            entity.Property(e => e.CheckinId).HasColumnName("CheckinID");
            entity.Property(e => e.CheckinTime)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnType("datetime");
            entity.Property(e => e.DeviceId).HasColumnName("DeviceID");
            entity.Property(e => e.ImagePath).HasMaxLength(255);
            entity.Property(e => e.Phone).HasMaxLength(20);
        });

        modelBuilder.Entity<Facedevice>(entity =>
        {
            entity.HasKey(e => e.DeviceId).HasName("PRIMARY");

            entity.ToTable("facedevices");

            entity.HasIndex(e => e.BranchId, "BranchID");

            entity.Property(e => e.DeviceId).HasColumnName("DeviceID");
            entity.Property(e => e.BranchId).HasColumnName("BranchID");
            entity.Property(e => e.DeviceName).HasMaxLength(100);
            entity.Property(e => e.Location).HasMaxLength(100);
            entity.Property(e => e.Status)
                .HasMaxLength(20)
                .HasDefaultValueSql("'ACTIVE'");
        });

        modelBuilder.Entity<Incidentassignment>(entity =>
        {
            entity.HasKey(e => e.AssignmentId).HasName("PRIMARY");

            entity.ToTable("incidentassignments");

            entity.HasIndex(e => e.AssignedBy, "AssignedBy");

            entity.HasIndex(e => e.IncidentId, "IncidentID");

            entity.HasIndex(e => e.TechnicianPhone, "TechnicianPhone");

            entity.Property(e => e.AssignmentId).HasColumnName("AssignmentID");
            entity.Property(e => e.AssignedAt)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnType("datetime");
            entity.Property(e => e.AssignedBy).HasMaxLength(20);
            entity.Property(e => e.CompletedAt).HasColumnType("datetime");
            entity.Property(e => e.IncidentId).HasColumnName("IncidentID");
            entity.Property(e => e.Status)
                .HasMaxLength(20)
                .HasDefaultValueSql("'ASSIGNED'");
            entity.Property(e => e.TechnicianPhone).HasMaxLength(20);
        });

        modelBuilder.Entity<Incidentimage>(entity =>
        {
            entity.HasKey(e => e.ImageId).HasName("PRIMARY");

            entity.ToTable("incidentimages");

            entity.HasIndex(e => e.IncidentId, "IncidentID");

            entity.Property(e => e.ImageId).HasColumnName("ImageID");
            entity.Property(e => e.ImagePath).HasMaxLength(255);
            entity.Property(e => e.IncidentId).HasColumnName("IncidentID");
            entity.Property(e => e.UploadedAt)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnType("datetime");
        });

        modelBuilder.Entity<Incidentreport>(entity =>
        {
            entity.HasKey(e => e.IncidentId).HasName("PRIMARY");

            entity.ToTable("incidentreports");

            entity.HasIndex(e => e.BranchId, "BranchID");

            entity.HasIndex(e => e.ReportedBy, "ReportedBy");

            entity.Property(e => e.IncidentId).HasColumnName("IncidentID");
            entity.Property(e => e.BranchId).HasColumnName("BranchID");
            entity.Property(e => e.CreatedAt)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnType("datetime");
            entity.Property(e => e.Description).HasColumnType("text");
            entity.Property(e => e.Priority)
                .HasMaxLength(20)
                .HasDefaultValueSql("'MEDIUM'");
            entity.Property(e => e.ReportedBy).HasMaxLength(20);
            entity.Property(e => e.Status)
                .HasMaxLength(20)
                .HasDefaultValueSql("'PENDING'");
            entity.Property(e => e.Title).HasMaxLength(200);
        });

        modelBuilder.Entity<Incidentstatushistory>(entity =>
        {
            entity.HasKey(e => e.HistoryId).HasName("PRIMARY");

            entity.ToTable("incidentstatushistory");

            entity.HasIndex(e => e.IncidentId, "IncidentID");

            entity.HasIndex(e => e.UpdatedBy, "UpdatedBy");

            entity.Property(e => e.HistoryId).HasColumnName("HistoryID");
            entity.Property(e => e.IncidentId).HasColumnName("IncidentID");
            entity.Property(e => e.Note).HasColumnType("text");
            entity.Property(e => e.Status).HasMaxLength(20);
            entity.Property(e => e.UpdatedAt)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnType("datetime");
            entity.Property(e => e.UpdatedBy).HasMaxLength(20);
        });

        modelBuilder.Entity<Member>(entity =>
        {
            entity.HasKey(e => e.Phone).HasName("PRIMARY");

            entity.ToTable("members");

            entity.HasIndex(e => e.BranchId, "BranchID");

            entity.Property(e => e.Phone).HasMaxLength(20);
            entity.Property(e => e.BranchId).HasColumnName("BranchID");
            entity.Property(e => e.CreatedAt)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnType("datetime");
            entity.Property(e => e.FaceImagePath).HasMaxLength(255);
            entity.Property(e => e.FullName).HasMaxLength(100);
            entity.Property(e => e.Gender).HasColumnType("enum('MALE','FEMALE','OTHER')");
            entity.Property(e => e.Status)
                .HasMaxLength(20)
                .HasDefaultValueSql("'ACTIVE'");
        });

        modelBuilder.Entity<Membershippackage>(entity =>
        {
            entity.HasKey(e => e.PackageId).HasName("PRIMARY");

            entity.ToTable("membershippackages");

            entity.Property(e => e.PackageId).HasColumnName("PackageID");
            entity.Property(e => e.CreatedAt)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnType("datetime");
            entity.Property(e => e.Description).HasColumnType("text");
            entity.Property(e => e.PackageName).HasMaxLength(100);
            entity.Property(e => e.Price).HasPrecision(10, 2);
        });

        modelBuilder.Entity<Membersubscription>(entity =>
        {
            entity.HasKey(e => e.SubscriptionId).HasName("PRIMARY");

            entity.ToTable("membersubscriptions");

            entity.HasIndex(e => e.PackageId, "PackageID");

            entity.HasIndex(e => e.Phone, "Phone");

            entity.Property(e => e.SubscriptionId).HasColumnName("SubscriptionID");
            entity.Property(e => e.CreatedAt)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnType("datetime");
            entity.Property(e => e.PackageId).HasColumnName("PackageID");
            entity.Property(e => e.Phone).HasMaxLength(20);
            entity.Property(e => e.Status)
                .HasMaxLength(20)
                .HasDefaultValueSql("'ACTIVE'");
        });

        modelBuilder.Entity<Paymenttransaction>(entity =>
        {
            entity.HasKey(e => e.TransactionId).HasName("PRIMARY");

            entity.ToTable("paymenttransactions");

            entity.HasIndex(e => e.PackageId, "PackageID");

            entity.HasIndex(e => e.Phone, "Phone");

            entity.Property(e => e.TransactionId).HasColumnName("TransactionID");
            entity.Property(e => e.Amount).HasPrecision(10, 2);
            entity.Property(e => e.CreatedAt)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnType("datetime");
            entity.Property(e => e.PackageId).HasColumnName("PackageID");
            entity.Property(e => e.PaymentGateway).HasMaxLength(50);
            entity.Property(e => e.Phone).HasMaxLength(20);
            entity.Property(e => e.Status).HasMaxLength(20);
            entity.Property(e => e.TransactionCode).HasMaxLength(100);
        });

        modelBuilder.Entity<Staff>(entity =>
        {
            entity.HasKey(e => e.Phone).HasName("PRIMARY");

            entity.ToTable("staff");

            entity.HasIndex(e => e.BranchId, "BranchID");

            entity.HasIndex(e => e.Username, "Username").IsUnique();

            entity.Property(e => e.Phone).HasMaxLength(20);
            entity.Property(e => e.BranchId).HasColumnName("BranchID");
            entity.Property(e => e.CreatedAt)
                .HasDefaultValueSql("CURRENT_TIMESTAMP")
                .HasColumnType("datetime");
            entity.Property(e => e.FullName).HasMaxLength(100);
            entity.Property(e => e.PasswordHash).HasMaxLength(255);
            entity.Property(e => e.Role).HasMaxLength(50);
            entity.Property(e => e.Status)
                .HasMaxLength(20)
                .HasDefaultValueSql("'ACTIVE'");
            entity.Property(e => e.Username).HasMaxLength(50);
        });

        OnModelCreatingPartial(modelBuilder);
    }

    partial void OnModelCreatingPartial(ModelBuilder modelBuilder);
}
