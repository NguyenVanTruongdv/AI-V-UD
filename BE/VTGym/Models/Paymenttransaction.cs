using System;
using System.Collections.Generic;

namespace VTGym.Models;

public partial class Paymenttransaction
{
    public int TransactionId { get; set; }

    public string Phone { get; set; } = null!;

    public int PackageId { get; set; }

    public decimal? Amount { get; set; }

    public string? PaymentGateway { get; set; }

    public string? TransactionCode { get; set; }

    public string? Status { get; set; }

    public DateTime? CreatedAt { get; set; }
}
