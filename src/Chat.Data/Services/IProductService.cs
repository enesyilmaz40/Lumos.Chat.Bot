using Chat.Core.Domain;

namespace Chat.Data.Services;

public interface IProductService
{
    Task<Product?> GetByCodeAsync(string code, CancellationToken cancellationToken = default);
    Task<IReadOnlyList<Product>> SearchAsync(string? text, string? categoryCode, string? cct, string? ipRating, CancellationToken cancellationToken = default);
}
