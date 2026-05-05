using System;
using System.Collections.Generic;

namespace VTGym.Models;

public partial class Member
{
    public string Phone { get; set; } = null!;

    public string FullName { get; set; } = null!;

    public string? Gender { get; set; }

    public int BranchId { get; set; }

    public DateOnly? JoinDate { get; set; }

    public string? Status { get; set; }

    public string? FaceImagePath { get; set; }

   public byte[]? FaceEncoding { get; set; }

    public DateTime? CreatedAt { get; set; }
}
