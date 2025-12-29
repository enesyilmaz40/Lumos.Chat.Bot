using System;
using System.ComponentModel.DataAnnotations.Schema;

namespace Chat.Core.Domain
{
    [Table("company_info")]
    public class CompanyInfo
    {
        [Column("company_info_id")]
        public int CompanyInfoId { get; set; }

        [Column("name")]
        public string Name { get; set; } = default!;

        [Column("founded_at")]
        public DateTime FoundedAt { get; set; }

        [Column("headquarters_city")]
        public string HeadquartersCity { get; set; } = default!;

        [Column("country")]
        public string Country { get; set; } = default!;

        [Column("description")]
        public string Description { get; set; } = default!;

        [Column("mission")]
        public string Mission { get; set; } = default!;

        [Column("vision")]
        public string Vision { get; set; } = default!;

        [Column("website")]
        public string Website { get; set; } = default!;

        [Column("phone")]
        public string Phone { get; set; } = default!;

        [Column("email")]
        public string Email { get; set; } = default!;
    }
}
