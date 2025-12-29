using Chat.Data;
using Chat.Data.Services;
using Codeblaze.SemanticKernel.Connectors.Ollama;
using Microsoft.EntityFrameworkCore;
using Microsoft.SemanticKernel;

namespace Chat.Api.Semantic;

public class KernelFactory
{
    private readonly IServiceProvider _rootProvider;
    private readonly IConfiguration _config;

    public KernelFactory(IServiceProvider rootProvider, IConfiguration config)
    {
        _rootProvider = rootProvider;
        _config = config;
    }

    public async Task<Kernel> CreateKernelAsync(string mode, CancellationToken cancellationToken = default)
    {
        try
        {
            // KENDİ scope’unu aç
            var scope = _rootProvider.CreateScope();
            var sp = scope.ServiceProvider;

            var db = sp.GetRequiredService<AppDbContext>();

            // Aktif chat modeli
            var chatModel = await db.AiModelConfigurations
                .Where(m => m.ModelType == "chat" && m.IsActive)
                .FirstOrDefaultAsync(cancellationToken);

            if (chatModel == null)
                throw new Exception("No active chat model found!");

            var modelName = chatModel.ModelName;
            var endpoint = _config["Ollama:Endpoint"] ?? "http://localhost:11434";

            // 1) Kernel builder
            var builder = Kernel.CreateBuilder()
                                .AddOllamaChatCompletion(modelName, endpoint);

            // HttpClient gerekiyorsa:
            builder.Services.AddHttpClient();

            // 2) Kernel’i oluştur
            var kernel = builder.Build();

            // 3) Servisleri DI’dan al
            var productService = sp.GetRequiredService<IProductService>();
            var companyService = sp.GetRequiredService<ICompanyService>();

            // 4) Plugin instance’larını KENDİN oluştur
            var productPlugin = new ProductPlugin(productService);
            var companyPlugin = new CompanyPlugin(companyService);

            // 5) Plugin’leri kernel’e ekle (örnekteki gibi)
            kernel.Plugins.AddFromObject(productPlugin, "product");
            kernel.Plugins.AddFromObject(companyPlugin, "company");

            // scope’u Dispose etmemek için kernel ile birlikte yaşasın istiyorsan
            // istersen scope'u bir wrapper içinde saklayabilirsin; şimdilik basit bırakıyorum.

            return kernel;
        }
        catch (Exception ex)
        {
            // Debug için hata burada patlasın
            throw;
        }
    }
}
