using Microsoft.AspNetCore.Mvc;
using VTGym.Services;
using VTGym.DTOs.Member;
using VTGym.DTOs.Face;

namespace VTGym.Controllers
{
    [ApiController]
    [Route("api/members")]
    public class MembersController : ControllerBase
    {
        private readonly MemberService _memberService;

        public MembersController(MemberService memberService)
        {
            _memberService = memberService;
        }

        // ==============================
        // 📌 CREATE MEMBER (REGISTER)
        // ==============================
        [HttpPost]
        public async Task<IActionResult> Create(MemberCreateDTO dto)
        {
            var result = await _memberService.CreateMember(dto);

            return Ok(result);
        }

        // ==============================
        // 📌 GET ALL FACE (CHO PYTHON)
        // ==============================
        [HttpGet("faces")]
        public IActionResult GetAllFaces()
        {
            var data = _memberService.GetAllFaces();
            return Ok(data);
        }

        // ==============================
        // 📌 GET MEMBER BY PHONE
        // ==============================
        [HttpGet("{phone}")]
        public IActionResult GetByPhone(string phone)
        {
            var user = _memberService.GetByPhone(phone);

            if (user == null)
                return NotFound();

            return Ok(user);
        }

        // ==============================
        // 📌 GET ALL MEMBERS (OPTIONAL)
        // ==============================
        [HttpGet]
        public IActionResult GetAll()
        {
            var data = _memberService.GetAllMembers(); // nếu bạn có
            return Ok(data);
        }
    }
}