using System.ComponentModel.DataAnnotations.Schema;

namespace Chat.Core.Domain;
[Table("ai_model_configuration")]
public class AiModelConfiguration
{
    [Column("ai_model_configuration_id")]
    public int AiModelConfigurationId { get; set; }

    [Column("name")]
    public string Name { get; set; } = default!;

    [Column("model_name")]
    public string ModelName { get; set; } = default!;

    [Column("provider")]
    public string Provider { get; set; } = "ollama";

    [Column("model_type")]
    public string ModelType { get; set; } = "chat";

    [Column("is_active")]
    public bool IsActive { get; set; }
}
