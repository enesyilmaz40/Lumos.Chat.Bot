using System.ComponentModel.DataAnnotations.Schema;

namespace Chat.Core.Domain
{
    [Table("file_knowledge_item")]
    public class FileKnowledgeItem
    {
        [Column("file_knowledge_item_id")]
        public int FileKnowledgeItemId { get; set; }

        [Column("file_path")]
        public string FilePath { get; set; } = default!;

        [Column("file_type")]
        public string FileType { get; set; } = default!;

        [Column("description")]
        public string Description { get; set; } = default!;
    }
}
