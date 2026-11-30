using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using WebApi.Models;

namespace WebApi.Controllers
{
    //[Authorize]
    [Route("api/[controller]")]
    [ApiController]
    public class AndroidController : ControllerBase
    {
        AppDbContext context;
      public  AndroidController(AppDbContext context)
        {
            this.context = context;
        }
        //[Authorize]
        [HttpPost("/login")]
        public IActionResult Login([FromBody] LoginReq body)
        {
            var user = context.Drivers.Where(u => u.Username.Trim() == body.username.Trim() && u.Password.Trim() == body.password.Trim()).FirstOrDefault();
            if(user  == null)
            {
                return NotFound("Driver Not found");
            }
            return Ok(user);
        }
    }
}
public class LoginReq
{
    public string username { get; set; }
    public string password { get; set; }
}
