using System.ComponentModel.DataAnnotations;

namespace InventoryApi.DTOs;

public record RegisterDto(
    [Required, MinLength(3), MaxLength(100)] string Username,
    [Required, EmailAddress] string Email,
    [Required, MinLength(6)] string Password);

public record LoginDto(
    [Required] string Username,
    [Required] string Password);

public record AuthResponseDto(
    string Username,
    string Email,
    string Role,
    string Token,
    DateTime ExpiresAt);
