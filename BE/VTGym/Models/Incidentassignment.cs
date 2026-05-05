using System;
using System.Collections.Generic;

namespace VTGym.Models;

public partial class Incidentassignment
{
    public int AssignmentId { get; set; }

    public int IncidentId { get; set; }

    public string TechnicianPhone { get; set; } = null!;

    public string AssignedBy { get; set; } = null!;

    public DateTime? AssignedAt { get; set; }

    public string? Status { get; set; }

    public DateTime? CompletedAt { get; set; }
}
