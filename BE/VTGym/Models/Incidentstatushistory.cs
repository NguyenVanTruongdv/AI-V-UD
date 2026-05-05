using System;
using System.Collections.Generic;

namespace VTGym.Models;

public partial class Incidentstatushistory
{
    public int HistoryId { get; set; }

    public int IncidentId { get; set; }

    public string Status { get; set; } = null!;

    public string? UpdatedBy { get; set; }

    public DateTime? UpdatedAt { get; set; }

    public string? Note { get; set; }
}
