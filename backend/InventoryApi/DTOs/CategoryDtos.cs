using System.ComponentModel.DataAnnotations;

namespace InventoryApi.DTOs;

public record CategoryDto(int Id, string Name, int ProductCount);

public record CreateCategoryDto([Required, MaxLength(120)] string Name);
