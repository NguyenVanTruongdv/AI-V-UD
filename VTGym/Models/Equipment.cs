using System;
using System.Collections.Generic;

namespace VTGym.Models;

public partial class Equipment
{
    public int EquipmentId { get; set; }

    public string? EquipmentName { get; set; }

    public int? Quantity { get; set; }

    public DateOnly? PurchaseDate { get; set; }

    public string? Status { get; set; }

    public int? BranchId { get; set; }
}
