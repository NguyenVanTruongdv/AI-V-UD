using System;
using System.Collections.Generic;

namespace VTGym.Models;

public partial class Facecheckin
{
    public int CheckinId { get; set; }

    public string Phone { get; set; } = null!;

    public int? DeviceId { get; set; }

    public DateTime? CheckinTime { get; set; }

    public float? Confidence { get; set; }

    public string? ImagePath { get; set; }
}
