using System;
using System.Collections.Generic;

namespace VTGym.Models;

public partial class Membersubscription
{
    public int SubscriptionId { get; set; }

    public string Phone { get; set; } = null!;

    public int PackageId { get; set; }

    public DateOnly StartDate { get; set; }

    public DateOnly EndDate { get; set; }

    public string? Status { get; set; }

    public DateTime? CreatedAt { get; set; }
}
