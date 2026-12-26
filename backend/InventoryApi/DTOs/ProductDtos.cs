using System.ComponentModel.DataAnnotations;

namespace InventoryApi.DTOs;

public record ProductDto(
    int Id,
    string Name,
    string? Description,
    decimal Price,
    int Quantity,
    int CategoryId,
    string CategoryName,
    DateTime CreatedAt);

public record CreateProductDto(
    [Required, MaxLength(200)] string Name,
    string? Description,
    [Range(0, double.MaxValue)] decimal Price,
    [Range(0, int.MaxValue)] int Quantity,
    [Required] int CategoryId);

public record UpdateProductDto(
    [Required, MaxLength(200)] string Name,
    string? Description,
    [Range(0, double.MaxValue)] decimal Price,
    [Range(0, int.MaxValue)] int Quantity,
    [Required] int CategoryId);
