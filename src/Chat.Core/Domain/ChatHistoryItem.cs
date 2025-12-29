using System;
using System.ComponentModel.DataAnnotations.Schema;

namespace Chat.Core.Domain
{
    [Table("chat_history_item")]
    public class ChatHistoryItem
    {
        [Column("chat_history_item_id")]
        public long ChatHistoryItemId { get; set; }

        [Column("conversation_id")]
        public string ConversationId { get; set; } = default!;

        [Column("mode")]
        public string Mode { get; set; } = default!;

        [Column("role")]
        public string Role { get; set; } = default!;

        [Column("message")]
        public string Message { get; set; } = default!;

        [Column("created_at")]
        public DateTime CreatedAt { get; set; }
    }
}
