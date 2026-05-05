using System;
using System.Collections.Generic;

namespace VTGym.Models;

public partial class Equipmentmaintenance
{
    public int MaintenanceId { get; set; }

    public int? EquipmentId { get; set; }

    public DateOnly? MaintenanceDate { get; set; }

    public string? Description { get; set; }

    public decimal? Cost { get; set; }
}
