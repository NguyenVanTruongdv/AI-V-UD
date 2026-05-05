using System;
using System.Collections.Generic;

namespace VTGym.Models;

public partial class Facedevice
{
    public int DeviceId { get; set; }

    public string? DeviceName { get; set; }

    public string? Location { get; set; }

    public int? BranchId { get; set; }

    public string? Status { get; set; }

    public DateOnly? InstalledDate { get; set; }
}
