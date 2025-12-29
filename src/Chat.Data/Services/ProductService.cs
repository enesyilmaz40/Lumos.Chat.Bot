using Chat.Core.Domain;
using Chat.Data;
using Microsoft.EntityFrameworkCore;

namespace Chat.Data.Services;

public class ProductService : IProductService
{
    private readonly AppDbContext _db;

    public ProductService(AppDbContext db)
    {
        _db = db;
    }

    public async Task<Product?> GetByCodeAsync(string code, CancellationToken cancellationToken = default)
    {
        return await _db.Products
            .FirstOrDefaultAsync(p => p.Code == code, cancellationToken);
    }

    public async Task<IReadOnlyList<Product>> SearchAsync(string? text, string? categoryCode, string? cct, string? ipRating, CancellationToken cancellationToken = default)
    {
        var query = _db.Products.AsQueryable();

        if (!string.IsNullOrWhiteSpace(text))
        {
            text = text.ToLowerInvariant();
            query = query.Where(p => p.Name.ToLower().Contains(text) || p.Code.ToLower().Contains(text));
        }

        if (!string.IsNullOrWhiteSpace(categoryCode))
        {
            var cat = await _db.ProductCategories.FirstOrDefaultAsync(c => c.Code == categoryCode, cancellationToken);
            if (cat != null)
            {
                query = query.Where(p => p.ProductCategoryId == cat.ProductCategoryId);
            }
        }

        if (!string.IsNullOrWhiteSpace(cct))
        {
            query = query.Where(p => p.Cct == cct);
        }

        if (!string.IsNullOrWhiteSpace(ipRating))
        {
            query = query.Where(p => p.IpRating == ipRating);
        }

        return await query.Take(50).ToListAsync(cancellationToken);
    }
}
