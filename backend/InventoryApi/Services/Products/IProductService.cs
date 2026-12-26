using InventoryApi.DTOs;

namespace InventoryApi.Services.Products;

public interface IProductService
{
    Task<IReadOnlyList<ProductDto>> GetAllAsync(string? search, int? categoryId);
    Task<ProductDto?> GetByIdAsync(int id);
    Task<ProductDto?> CreateAsync(CreateProductDto dto);
    Task<ProductDto?> UpdateAsync(int id, UpdateProductDto dto);
    Task<bool> DeleteAsync(int id);
}
