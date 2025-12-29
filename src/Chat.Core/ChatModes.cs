namespace Chat.Core;

public static class ChatModes
{
    public const string General = "general";
    public const string ProductExpert = "product";
    public const string StockAssistant = "stock";
    public const string CompanyInfo = "company";
    public const string SalesAssistant = "sales";

    public static readonly string[] All = new[]
    {
        General,
        ProductExpert,
        StockAssistant,
        CompanyInfo,
        SalesAssistant
    };
}
