using VTGym.Models;
using VTGym.DTOs.Member;
using VTGym.DTOs.Face;

namespace VTGym.Services
{
    public class MemberService
    {
        private readonly VtGymDbContext _context;

        public MemberService(VtGymDbContext context)
        {
            _context = context;
        }

        // ==============================
        // 📌 GET ALL MEMBERS
        // ==============================
        public List<MemberDTO> GetAllMembers()
        {
            return _context.Members
                .Select(x => new MemberDTO
                {
                    FullName = x.FullName,
                    Phone = x.Phone,
                    Gender = x.Gender,
                    FaceImagePath = x.FaceImagePath
                })
                .ToList();
        }

        // ==============================
        // 🔥 CREATE MEMBER (REGISTER)
        // ==============================
        public async Task<bool> CreateMember(MemberCreateDTO dto)
        {
            try
            {
                // ===== VALIDATE =====
                if (string.IsNullOrWhiteSpace(dto.Phone) ||
                    string.IsNullOrWhiteSpace(dto.FullName))
                {
                    Console.WriteLine("❌ Missing info");
                    return false;
                }

                // ===== CHECK DUPLICATE =====
                if (_context.Members.Any(x => x.Phone == dto.Phone))
                {
                    Console.WriteLine("❌ Phone duplicated");
                    return false;
                }

                string imagePath = null;

                // ==============================
                // 🖼️ SAVE IMAGE
                // ==============================
                if (!string.IsNullOrEmpty(dto.ImageBase64))
                {
                    try
                    {
                        var folder = Path.Combine(
                            Directory.GetCurrentDirectory(),
                            "wwwroot/images"
                        );

                        if (!Directory.Exists(folder))
                            Directory.CreateDirectory(folder);

                        var fileName = $"{dto.Phone}_{DateTime.Now.Ticks}.jpg";
                        var fullPath = Path.Combine(folder, fileName);

                        var base64 = dto.ImageBase64.Split(',')[1];
                        var bytes = Convert.FromBase64String(base64);

                        File.WriteAllBytes(fullPath, bytes);

                        imagePath = $"/images/{fileName}";
                    }
                    catch (Exception ex)
                    {
                        Console.WriteLine("❌ Save image error: " + ex.Message);
                        return false;
                    }
                }

                // ==============================
                // 🧠 HANDLE ENCODING
                // ==============================
                byte[] encodingBytes = null;

                if (dto.Encoding != null && dto.Encoding.Length > 0)
                {
                    encodingBytes = ToByteArray(dto.Encoding);
                }
                else
                {
                    Console.WriteLine("⚠️ Encoding null");
                }

                // ==============================
                // 🧠 CREATE ENTITY
                // ==============================
                var member = new Member
                {
                    Phone = dto.Phone,
                    FullName = dto.FullName,
                    Gender = dto.Gender,
                    BranchId = dto.BranchId,
                    JoinDate = DateOnly.FromDateTime(DateTime.Now),
                    CreatedAt = DateTime.Now,
                    Status = "Active",
                    FaceEncoding = encodingBytes, // 🔥 safe
                    FaceImagePath = imagePath
                };

                _context.Members.Add(member);
                _context.SaveChanges();

                Console.WriteLine("✅ Member saved");

                return true;
            }
            catch (Exception ex)
            {
                Console.WriteLine("❌ CreateMember error: " + ex.Message);
                return false;
            }
        }

        // ==============================
        // 📌 GET MEMBER BY PHONE
        // ==============================
        public MemberDTO GetByPhone(string phone)
        {
            return _context.Members
                .Where(x => x.Phone == phone)
                .Select(x => new MemberDTO
                {
                    FullName = x.FullName,
                    Phone = x.Phone,
                    Gender = x.Gender,
                    FaceImagePath = x.FaceImagePath,
                    BranchId = x.BranchId
                })
                .FirstOrDefault();
        }

        // ==============================
        // 📌 GET ALL FACES (FOR PYTHON)
        // ==============================
        public List<FaceDTO> GetAllFaces()
        {
            var members = _context.Members
                .Where(x => x.FaceEncoding != null)
                .ToList();

            var result = members.Select(x => new FaceDTO
            {
                Phone = x.Phone,
                Encoding = ToFloatArray(x.FaceEncoding!)
            }).ToList();

            return result;
        }

        // ==============================
        // 🔧 CONVERT BYTE ↔ FLOAT
        // ==============================
        private byte[] ToByteArray(float[] arr)
        {
            try
            {
                if (arr == null || arr.Length == 0)
                    return null;

                var bytes = new byte[arr.Length * 4];
                Buffer.BlockCopy(arr, 0, bytes, 0, bytes.Length);
                return bytes;
            }
            catch (Exception ex)
            {
                Console.WriteLine("❌ ToByteArray error: " + ex.Message);
                return null;
            }
        }

        private float[] ToFloatArray(byte[] bytes)
        {
            try
            {
                if (bytes == null || bytes.Length == 0)
                    return new float[0];

                var arr = new float[bytes.Length / 4];
                Buffer.BlockCopy(bytes, 0, arr, 0, bytes.Length);
                return arr;
            }
            catch (Exception ex)
            {
                Console.WriteLine("❌ ToFloatArray error: " + ex.Message);
                return new float[0];
            }
        }
    }
}