using System;
using System.Collections.Generic;

namespace VTGym.Models;

public partial class Incidentimage
{
    public int ImageId { get; set; }

    public int IncidentId { get; set; }

    public string ImagePath { get; set; } = null!;

    public DateTime? UploadedAt { get; set; }
}
