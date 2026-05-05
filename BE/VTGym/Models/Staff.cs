using System;
using System.Collections.Generic;

namespace VTGym.Models;

public partial class Staff
{
    public string Phone { get; set; } = null!;

    public string? FullName { get; set; }

    public string? Username { get; set; }

    public string? PasswordHash { get; set; }

    public string? Role { get; set; }

    public int? BranchId { get; set; }

    public string? Status { get; set; }

    public DateTime? CreatedAt { get; set; }
}
