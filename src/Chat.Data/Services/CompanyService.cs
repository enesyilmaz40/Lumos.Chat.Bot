using Chat.Core.Domain;
using Microsoft.EntityFrameworkCore;

namespace Chat.Data.Services;

public class CompanyService : ICompanyService
{
    private readonly AppDbContext _db;

    public CompanyService(AppDbContext db)
    {
        _db = db;
    }

    public async Task<CompanyInfo> GetCompanyInfoAsync(CancellationToken cancellationToken = default)
    {
        var info = await _db.CompanyInfos.FirstOrDefaultAsync(cancellationToken);

        if (info == null)
            throw new InvalidOperationException("Company info not found in database.");

        return info;
    }
}
