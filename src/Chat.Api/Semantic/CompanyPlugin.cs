using Chat.Core.Domain;
using Chat.Data.Services;
using Microsoft.SemanticKernel;
using System.ComponentModel;

namespace Chat.Api.Semantic;

public class CompanyPlugin
{
    private readonly ICompanyService _companyService;

    public CompanyPlugin(ICompanyService companyService)
    {
        _companyService = companyService;
    }

    [KernelFunction("company_info")]
    [Description("Provides real company information of the lighting manufacturer.")]
    public async Task<CompanyInfo> GetCompanyInfoAsync()
    {
        return await _companyService.GetCompanyInfoAsync();
    }
}
