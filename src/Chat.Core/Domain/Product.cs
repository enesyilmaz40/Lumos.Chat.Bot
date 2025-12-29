using System.ComponentModel.DataAnnotations.Schema;

namespace Chat.Core.Domain
{
    [Table("product")]
    public class Product
    {
        [Column("product_id")]
        public int ProductId { get; set; }

        [Column("product_category_id")]
        public int ProductCategoryId { get; set; }

        [Column("name")]
        public string Name { get; set; } = default!;

        [Column("code")]
        public string Code { get; set; } = default!;

        [Column("watt")]
        public decimal Watt { get; set; }

        [Column("lumen")]
        public int Lumen { get; set; }

        [Column("cct")]
        public string Cct { get; set; } = default!;

        [Column("cri")]
        public string Cri { get; set; } = default!;

        [Column("ip_rating")]
        public string IpRating { get; set; } = default!;

        [Column("body_material")]
        public string BodyMaterial { get; set; } = default!;

        [Column("warranty_months")]
        public int WarrantyMonths { get; set; }

        [Column("price")]
        public decimal Price { get; set; }

        [Column("stock_quantity")]
        public int StockQuantity { get; set; }

        [Column("mounting_type")]
        public string MountingType { get; set; } = default!;

        [Column("application_areas")]
        public string ApplicationAreas { get; set; } = default!;

        [Column("description")]
        public string Description { get; set; } = default!;
    }
}
