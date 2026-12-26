using InventoryApi.Data;
using InventoryApi.Domain.Entities;
using InventoryApi.DTOs;
using Microsoft.EntityFrameworkCore;

namespace InventoryApi.Services.Categories;

public class CategoryService : ICategoryService
{
    private readonly AppDbContext _db;

    public CategoryService(AppDbContext db) => _db = db;

    public async Task<IReadOnlyList<CategoryDto>> GetAllAsync()
    {
        return await _db.Categories
            .AsNoTracking()
            .OrderBy(c => c.Name)
            .Select(c => new CategoryDto(c.Id, c.Name, c.Products.Count))
            .ToListAsync();
    }

    public async Task<CategoryDto?> CreateAsync(CreateCategoryDto dto)
    {
        var name = dto.Name.Trim();
        if (await _db.Categories.AnyAsync(c => c.Name == name))
            return null; // duplicate

        var category = new Category { Name = name };
        _db.Categories.Add(category);
        await _db.SaveChangesAsync();
        return new CategoryDto(category.Id, category.Name, 0);
    }

    public async Task<bool> DeleteAsync(int id)
    {
        var category = await _db.Categories.FirstOrDefaultAsync(c => c.Id == id);
        if (category is null) return false;

        // Prevent deleting a category that still has products
        if (await _db.Products.AnyAsync(p => p.CategoryId == id))
            return false;

        _db.Categories.Remove(category);
        await _db.SaveChangesAsync();
        return true;
    }
}
