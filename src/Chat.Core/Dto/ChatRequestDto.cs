namespace Chat.Core.Dto;

public class ChatRequestDto
{
    public string ConversationId { get; set; } = Guid.NewGuid().ToString("N");
    public string Mode { get; set; } = "general";
    public string Message { get; set; } = default!;
}
