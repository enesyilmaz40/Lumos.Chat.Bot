using Chat.Api.Semantic;
using Chat.Core.Dto;
using Chat.Data;
using Chat.Data.Services;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using Microsoft.SemanticKernel;
using Microsoft.SemanticKernel.ChatCompletion;

var builder = WebApplication.CreateBuilder(args);

builder.Services.AddDbContext<AppDbContext>(options =>
{
    options.UseNpgsql(builder.Configuration.GetConnectionString("Default"));
});

builder.Services.AddScoped<IProductService, ProductService>();
builder.Services.AddScoped<ICompanyService, CompanyService>();

//builder.Services.AddScoped<ProductPlugin>();
//builder.Services.AddScoped<CompanyPlugin>();

builder.Services.AddSingleton<KernelFactory>();

builder.Services.AddEndpointsApiExplorer();
builder.Services.AddSwaggerGen();

builder.Services.AddCors(options =>
{
    options.AddDefaultPolicy(policy =>
    {
        policy.AllowAnyHeader().AllowAnyMethod().AllowAnyOrigin();
    });
});

var app = builder.Build();

app.UseCors();
app.UseSwagger();
app.UseSwaggerUI();

app.MapGet("/", () => Results.Redirect("/swagger"));

app.MapPost("/api/chat", async (
    [FromBody] ChatRequestDto request,
    KernelFactory kernelFactory,
    AppDbContext db,
    CancellationToken cancellationToken) =>
{
    if (string.IsNullOrWhiteSpace(request.Message))
        return Results.BadRequest("Message is required");

    if (string.IsNullOrWhiteSpace(request.ConversationId))
        request.ConversationId = Guid.NewGuid().ToString("N");

    var kernel = await kernelFactory.CreateKernelAsync(request.Mode, cancellationToken);
    var chatService = kernel.GetRequiredService<IChatCompletionService>();
    var history = new ChatHistory();

    // Load last messages from DB
    var lastMessages = db.ChatHistoryItems
        .Where(h => h.ConversationId == request.ConversationId)
        .OrderBy(h => h.CreatedAt)
        .Take(20)
        .ToList();

    foreach (var msg in lastMessages)
    {
        if (msg.Role == "user") history.AddUserMessage(msg.Message);
        else if (msg.Role == "assistant") history.AddAssistantMessage(msg.Message);
        else history.AddSystemMessage(msg.Message);
    }

    // Add a system message based on mode
    var systemText = request.Mode switch
    {
        "product" =>
            "Sen bir aydınlatma ürün uzmanısın. Tüm cevapları TÜRKÇE ver. " +
            "Sadece gerçek ürün bilgilerine odaklan (lümen, güç, CCT, IP sınıfı, malzeme, kullanım alanı vb.). " +
            "Gerektiğinde ürün bilgilerini almak için 'product' pluginini kullan.",

        "stock" =>
            "Sen bir stok ve depo asistanısın. Tüm cevapları TÜRKÇE ver. " +
            "Kullanıcı ürün stok durumu, adet, depo lokasyonu gibi konular sorarsa net ve teknik yanıtlar ver.",

        "company" =>
            "Sen bir profesyonel mimari aydınlatma üreticisi için kurumsal bilgi sağlayan asistansın. " +
            "Tüm cevapları TÜRKÇE ver. " +
            "Şirket hakkında bilgi gerekir ise 'company' pluginini kullan.",

        "sales" =>
            "Sen bir satış ve teklif oluşturma asistanısın. Tüm cevapları TÜRKÇE ver. " +
            "Kullanıcıya doğru ürünü önermek, fiyat stratejisi ve teklif metni oluşturmak senin görevin.",

        _ =>
            "Sen profesyonel bir aydınlatma üreticisi için çalışan yardımcı bir asistansın. " +
            "Tüm cevapları TÜRKÇE ver ve net, kısa, anlaşılır yanıtlar üret."
    };


    history.AddSystemMessage(systemText);
    history.AddUserMessage(request.Message);

    var settings = new PromptExecutionSettings();


    settings.ExtensionData = new Dictionary<string, object>
    {
        ["temperature"] = 0.5,
        ["top_p"] = 0.95,
        ["max_tokens"] = 512
    };


    var result = await chatService.GetChatMessageContentAsync(history, settings, cancellationToken: cancellationToken);
    var answer = result.Content ?? string.Empty;

    // Save to DB
    db.ChatHistoryItems.Add(new Chat.Core.Domain.ChatHistoryItem
    {
        ConversationId = request.ConversationId,
        Mode = request.Mode,
        Role = "user",
        Message = request.Message,
        CreatedAt = DateTime.UtcNow
    });

    db.ChatHistoryItems.Add(new Chat.Core.Domain.ChatHistoryItem
    {
        ConversationId = request.ConversationId,
        Mode = request.Mode,
        Role = "assistant",
        Message = answer,
        CreatedAt = DateTime.UtcNow
    });

    await db.SaveChangesAsync(cancellationToken);

    var response = new ChatResponseDto
    {
        ConversationId = request.ConversationId,
        Mode = request.Mode,
        Answer = answer
    };

    return Results.Ok(response);
});

app.Run();
