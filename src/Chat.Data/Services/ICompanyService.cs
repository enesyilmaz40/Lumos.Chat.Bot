using Chat.Core.Domain;

namespace Chat.Data.Services;

public interface ICompanyService
{
    Task<CompanyInfo> GetCompanyInfoAsync(CancellationToken cancellationToken = default);
}
