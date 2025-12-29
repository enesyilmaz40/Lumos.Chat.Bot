using System.ComponentModel.DataAnnotations.Schema;

namespace Chat.Core.Domain
{
    [Table("product_category")]
    public class ProductCategory
    {
        [Column("product_category_id")]
        public int ProductCategoryId { get; set; }

        [Column("name")]
        public string Name { get; set; } = default!;

        [Column("code")]
        public string Code { get; set; } = default!;

        [Column("description")]
        public string Description { get; set; } = default!;
    }
}
