using InventoryApi.Data;
using InventoryApi.Domain.Entities;
using InventoryApi.DTOs;
using Microsoft.EntityFrameworkCore;

namespace InventoryApi.Services.Products;

public class ProductService : IProductService
{
    private readonly AppDbContext _db;

    public ProductService(AppDbContext db) => _db = db;

    private static ProductDto Map(Product p) => new(
        p.Id, p.Name, p.Description, p.Price, p.Quantity,
        p.CategoryId, p.Category?.Name ?? string.Empty, p.CreatedAt);

    public async Task<IReadOnlyList<ProductDto>> GetAllAsync(string? search, int? categoryId)
    {
        var query = _db.Products.Include(p => p.Category).AsNoTracking().AsQueryable();

        if (!string.IsNullOrWhiteSpace(search))
            query = query.Where(p => p.Name.Contains(search));

        if (categoryId is not null)
            query = query.Where(p => p.CategoryId == categoryId);

        var items = await query.OrderByDescending(p => p.CreatedAt).ToListAsync();
        return items.Select(Map).ToList();
    }

    public async Task<ProductDto?> GetByIdAsync(int id)
    {
        var p = await _db.Products.Include(x => x.Category)
            .AsNoTracking().FirstOrDefaultAsync(x => x.Id == id);
        return p is null ? null : Map(p);
    }

    public async Task<ProductDto?> CreateAsync(CreateProductDto dto)
    {
        if (!await _db.Categories.AnyAsync(c => c.Id == dto.CategoryId))
            return null; // invalid category

        var product = new Product
        {
            Name = dto.Name.Trim(),
            Description = dto.Description,
            Price = dto.Price,
            Quantity = dto.Quantity,
            CategoryId = dto.CategoryId,
        };

        _db.Products.Add(product);
        await _db.SaveChangesAsync();
        return await GetByIdAsync(product.Id);
    }

    public async Task<ProductDto?> UpdateAsync(int id, UpdateProductDto dto)
    {
        var product = await _db.Products.FirstOrDefaultAsync(p => p.Id == id);
        if (product is null) return null;

        if (!await _db.Categories.AnyAsync(c => c.Id == dto.CategoryId))
            return null;

        product.Name = dto.Name.Trim();
        product.Description = dto.Description;
        product.Price = dto.Price;
        product.Quantity = dto.Quantity;
        product.CategoryId = dto.CategoryId;

        await _db.SaveChangesAsync();
        return await GetByIdAsync(product.Id);
    }

    public async Task<bool> DeleteAsync(int id)
    {
        var product = await _db.Products.FirstOrDefaultAsync(p => p.Id == id);
        if (product is null) return false;

        _db.Products.Remove(product);
        await _db.SaveChangesAsync();
        return true;
    }
}
