using Microsoft.EntityFrameworkCore;
using VTGym.Models;

public class FaceCheckinService
{
    private readonly VtGymDbContext _context;

    public FaceCheckinService(VtGymDbContext context)
    {
        _context = context;
    }

    // ===== SAVE =====
    public async Task Add(CheckinDto dto)
    {
        var c = new Facecheckin
        {
            Phone = dto.Phone,
            DeviceId = dto.DeviceId,
            Confidence = dto.Confidence,
            ImagePath = dto.ImagePath,
            CheckinTime = DateTime.Now
        };

        _context.Facecheckins.Add(c);
        await _context.SaveChangesAsync();
    }

    // ===== GET HISTORY =====
    public async Task<List<object>> GetHistory()
    {
        return await _context.Facecheckins
            .OrderByDescending(x => x.CheckinTime)
            .Take(50)
            .Join(_context.Members,
                c => c.Phone,
                m => m.Phone,
                (c, m) => new
                {
                    phone = c.Phone,
                    name = m.FullName,
                    avatar = m.FaceImagePath,
                    checkinTime = c.CheckinTime,
                    confidence = c.Confidence,
                    deviceId = c.DeviceId
                })
            .ToListAsync<object>();
    }
}