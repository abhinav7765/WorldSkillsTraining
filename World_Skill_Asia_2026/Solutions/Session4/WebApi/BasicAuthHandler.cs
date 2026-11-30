using Microsoft.AspNetCore.Authentication;
using Microsoft.Extensions.Options;
using System.Buffers.Text;
using System.Security.Claims;
using System.Security.Principal;
using System.Text;
using System.Text.Encodings.Web;

namespace WebApi
{
    public class BasicAuthHandler : AuthenticationHandler<AuthenticationSchemeOptions>
    {
        public BasicAuthHandler(IOptionsMonitor<AuthenticationSchemeOptions> options, ILoggerFactory logger, UrlEncoder encoder) : base(options, logger, encoder)
        {
        }
        protected override async Task<AuthenticateResult> HandleAuthenticateAsync()
        {
        
            if (!Request.Headers.ContainsKey("Authorization"))
            {
                return AuthenticateResult.Fail("No Auth Header found");
            }
            var authString = Request.Headers["Authorization"].ToString();
             if(!authString.StartsWith("Basic "))
            {
                return AuthenticateResult.Fail("Invalid Auth Header");
            }
            var base64String = authString.Substring("Basic ".Length);
            var credentials = Encoding.UTF8.GetString(Convert.FromBase64String(authString)).Split(":" , 2);
            if (credentials[0]== "Admin" && credentials[1]== "WSC2026")
            {
                var claims = new[]
                {
                 new Claim(ClaimTypes.Name , "Admin"),
                 new Claim(ClaimTypes.Role , "Admin")
                };
                var identity = new ClaimsIdentity(claims, Scheme.Name);
                var principal = new ClaimsPrincipal(identity);
                var ticket = new AuthenticationTicket(principal, Scheme.Name);
                return AuthenticateResult.Success(ticket);
            }
            return AuthenticateResult.Fail("Invalid Credentials");
        }
    }
}
