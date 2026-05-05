public class CheckinDto
{
    public string Phone { get; set; } = null!;
    public int? DeviceId { get; set; }
    public float? Confidence { get; set; }
    public string? ImagePath { get; set; }
}