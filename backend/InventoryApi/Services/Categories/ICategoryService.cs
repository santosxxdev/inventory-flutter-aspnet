using InventoryApi.DTOs;

namespace InventoryApi.Services.Categories;

public interface ICategoryService
{
    Task<IReadOnlyList<CategoryDto>> GetAllAsync();
    Task<CategoryDto?> CreateAsync(CreateCategoryDto dto);
    Task<bool> DeleteAsync(int id);
}
