namespace VTGym.DTOs.Member
{
    public class MemberCreateDTO
    {
        public string Phone { get; set; }
        public string FullName { get; set; }
        public string Gender { get; set; }
        public int BranchId { get; set; }

        public float[] Encoding { get; set; }
        public string ImageBase64 { get; set; }
    }
}