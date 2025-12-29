namespace Chat.Core.Dto;

public class ChatResponseDto
{
    public string ConversationId { get; set; } = default!;
    public string Mode { get; set; } = default!;
    public string Answer { get; set; } = default!;
}
