using Chat.Data.Services;
using Microsoft.SemanticKernel;

namespace Chat.Api.Semantic
{
    public class ProductPlugin
    {
        private readonly IProductService _productService;

        public ProductPlugin(IProductService productService)
        {
            _productService = productService;
        }


        [KernelFunction("get_product_by_code")]
        public async Task<string> GetProductByCodeAsync(string code, CancellationToken cancellationToken = default)
        {
            if (string.IsNullOrWhiteSpace(code))
                return "Ürün kodu boş olamaz.";

            var product = await _productService.GetByCodeAsync(code, cancellationToken);

            if (product == null)
                return $"Bu koda ait ürün bulunamadı: {code}";

            return $"{product.Name} | {product.Watt}W | {product.Lumen} lm | {product.Price}₺ | Stok: {product.StockQuantity}";
        }

        [KernelFunction("search_products")]
        public async Task<string> SearchProductsAsync(
            string? text,
            string? categoryCode,
            string? cct,
            string? ipRating,
            CancellationToken cancellationToken = default)
        {
            var list = await _productService.SearchAsync(text, categoryCode, cct, ipRating, cancellationToken);

            if (list == null || list.Count == 0)
                return "Aramaya uygun ürün bulunamadı.";

            return string.Join("\n", list.Select(p =>
                $"{p.Code} | {p.Name} | {p.Watt}W | {p.Price}₺"));
        }
    }
}
