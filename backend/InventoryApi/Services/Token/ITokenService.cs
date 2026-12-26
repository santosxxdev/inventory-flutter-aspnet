using InventoryApi.Domain.Entities;

namespace InventoryApi.Services.Token;

public interface ITokenService
{
    (string token, DateTime expiresAt) CreateToken(AppUser user);
}
