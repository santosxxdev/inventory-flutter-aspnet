using System.Security.Cryptography;
using System.Text;
using InventoryApi.Data;
using InventoryApi.Domain.Entities;
using InventoryApi.DTOs;
using InventoryApi.Services.Token;
using Microsoft.EntityFrameworkCore;

namespace InventoryApi.Services.Auth;

public class AuthService : IAuthService
{
    private readonly AppDbContext _db;
    private readonly ITokenService _tokenService;

    public AuthService(AppDbContext db, ITokenService tokenService)
    {
        _db = db;
        _tokenService = tokenService;
    }

    public async Task<AuthResponseDto?> RegisterAsync(RegisterDto dto)
    {
        var username = dto.Username.Trim();
        if (await _db.Users.AnyAsync(u => u.Username == username || u.Email == dto.Email))
            return null; // username/email already taken

        using var hmac = new HMACSHA512();
        var user = new AppUser
        {
            Username = username,
            Email = dto.Email.Trim().ToLowerInvariant(),
            PasswordSalt = hmac.Key,
            PasswordHash = hmac.ComputeHash(Encoding.UTF8.GetBytes(dto.Password)),
            Role = "User",
        };

        _db.Users.Add(user);
        await _db.SaveChangesAsync();

        var (token, expiresAt) = _tokenService.CreateToken(user);
        return new AuthResponseDto(user.Username, user.Email, user.Role, token, expiresAt);
    }

    public async Task<AuthResponseDto?> LoginAsync(LoginDto dto)
    {
        var user = await _db.Users.FirstOrDefaultAsync(u => u.Username == dto.Username.Trim());
        if (user is null) return null;

        using var hmac = new HMACSHA512(user.PasswordSalt);
        var computed = hmac.ComputeHash(Encoding.UTF8.GetBytes(dto.Password));
        if (!computed.SequenceEqual(user.PasswordHash)) return null;

        var (token, expiresAt) = _tokenService.CreateToken(user);
        return new AuthResponseDto(user.Username, user.Email, user.Role, token, expiresAt);
    }
}
