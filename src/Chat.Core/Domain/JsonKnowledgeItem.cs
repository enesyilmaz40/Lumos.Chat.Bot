using System.ComponentModel.DataAnnotations.Schema;

namespace Chat.Core.Domain
{
    [Table("json_knowledge_item")]
    public class JsonKnowledgeItem
    {
        [Column("json_knowledge_item_id")]
        public int JsonKnowledgeItemId { get; set; }

        [Column("source")]
        public string Source { get; set; } = default!;

        [Column("key")]
        public string Key { get; set; } = default!;

        [Column("json_payload")]
        public string JsonPayload { get; set; } = default!;
    }
}
