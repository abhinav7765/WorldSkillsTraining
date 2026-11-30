using Microsoft.AspNetCore.Mvc;
using System.Collections.Concurrent;
using WebApi.Models;

namespace WebApi.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class AndroidWindowInteraction : ControllerBase
    {
        private static ConcurrentDictionary<string, List<string>>
            notifications =
                new ConcurrentDictionary<string, List<string>>();

        private readonly AppDbContext context;

        public AndroidWindowInteraction(AppDbContext context)
        {
            this.context = context;
        }

        [HttpGet("read/{id}")]
        public IActionResult Read(string id)
        {
            if (!notifications.ContainsKey(id))
            {
                return NotFound();
            }
            var notif = notifications[id];
            notifications.Remove(notif);
            return Ok();
        }
        [HttpPost("notification/{id}")]
        public IActionResult Notify(
            [FromBody] string? message,
            [FromRoute] string id)
        {
            id = id.Trim();

            if (string.IsNullOrWhiteSpace(message))
            {
                if (notifications.ContainsKey(id))
                {
                    return Ok(notifications[id]);
                }
                return BadRequest("Message is empty");
            }

            if (!notifications.ContainsKey(id))
            {
                notifications[id] = new List<string>();
            }

            notifications[id].Add(message);

            return Ok(notifications[id]);
        }
    }
}