using Microsoft.AspNetCore.Mvc;

[ApiController]
[Route("api/checkin")]
public class FaceCheckinController : ControllerBase
{
    private readonly FaceCheckinService _service;

    public FaceCheckinController(FaceCheckinService service)
    {
        _service = service;
    }

    // ===== POST =====
    [HttpPost]
    public async Task<IActionResult> Add([FromBody] CheckinDto dto)
    {
        if (string.IsNullOrEmpty(dto.Phone))
            return BadRequest("Phone is required");

        await _service.Add(dto);

        return Ok(new { message = "Saved" });
    }

    // ===== GET =====
    [HttpGet]
    public async Task<IActionResult> Get()
    {
        var data = await _service.GetHistory();
        return Ok(data);
    }
}