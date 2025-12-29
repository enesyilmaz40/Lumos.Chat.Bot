using Chat.Core.Domain;
using Microsoft.EntityFrameworkCore;

namespace Chat.Data;

public class AppDbContext : DbContext
{
    public AppDbContext(DbContextOptions<AppDbContext> options) : base(options)
    {
    }

    public DbSet<CompanyInfo> CompanyInfos => Set<CompanyInfo>();
    public DbSet<ProductCategory> ProductCategories => Set<ProductCategory>();
    public DbSet<Product> Products => Set<Product>();
    public DbSet<ChatHistoryItem> ChatHistoryItems => Set<ChatHistoryItem>();
    public DbSet<AiModelConfiguration> AiModelConfigurations => Set<AiModelConfiguration>();
    public DbSet<JsonKnowledgeItem> JsonKnowledgeItems => Set<JsonKnowledgeItem>();
    public DbSet<FileKnowledgeItem> FileKnowledgeItems => Set<FileKnowledgeItem>();

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        base.OnModelCreating(modelBuilder);

        modelBuilder.Entity<ProductCategory>()
            .HasIndex(x => x.Code)
            .IsUnique();

        modelBuilder.Entity<Product>()
            .HasIndex(x => x.Code)
            .IsUnique();

        modelBuilder.Entity<AiModelConfiguration>()
            .HasIndex(x => new { x.ModelType, x.IsActive });

        modelBuilder.Entity<ChatHistoryItem>()
            .HasIndex(x => x.ConversationId);
    }
}
