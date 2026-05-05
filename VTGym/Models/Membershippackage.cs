using System;
using System.Collections.Generic;

namespace VTGym.Models;

public partial class Membershippackage
{
    public int PackageId { get; set; }

    public string PackageName { get; set; } = null!;

    public int DurationDays { get; set; }

    public decimal Price { get; set; }

    public string? Description { get; set; }

    public DateTime? CreatedAt { get; set; }
}
