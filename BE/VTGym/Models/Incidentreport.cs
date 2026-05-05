using System;
using System.Collections.Generic;

namespace VTGym.Models;

public partial class Incidentreport
{
    public int IncidentId { get; set; }

    public string Title { get; set; } = null!;

    public string? Description { get; set; }

    public string ReportedBy { get; set; } = null!;

    public int? BranchId { get; set; }

    public string? Priority { get; set; }

    public string? Status { get; set; }

    public DateTime? CreatedAt { get; set; }
}
