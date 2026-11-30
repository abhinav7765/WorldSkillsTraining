using ChatsAPI.Models;
using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;

namespace ChatsAPI.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class ChatsController : ControllerBase
    {
        Models.AppDbContext context = new Models.AppDbContext();
        [HttpPost("login")]
        public IActionResult Login([FromBody] LoginReq req)
        {
            var user = context.Users.Where(u => u.Username == req.Username && u.Password == req.Password).FirstOrDefault();
            if (user == null) return NoContent();
            return Ok(user);
        }
        [HttpGet("{senderId}/{reciverId}")]
        public IActionResult getChatById(int senderId, int reciverId)
        {
            var chats = context.Chats.Where(u => (u.SenderId == senderId && u.ReceiverId == reciverId )|| (u.SenderId == reciverId  && u.ReceiverId == senderId)).OrderByDescending(u=> u.SentAt).ToList();
            return Ok(chats);
        }
        [HttpGet("users/{userId}")]
        public IActionResult getUsers(int userId)
        {
            var users = context.Users.Where(u => u.UserId != userId).ToList();
            return Ok(users);
        }
        [HttpGet("previews/{userId}")]
        public IActionResult GetPreview(int userId)
        {
            var previews = context.Users
                .Where(u => u.UserId != userId)
                .Select(u => new ChatPreview
                {
                    UserId = u.UserId,
                    DisplayName = u.DisplayName,
                    Username = u.Username,

                    // Last message between current user and this user
                    LastMessage = context.Chats
                        .Where(c =>
                            (c.SenderId == userId && c.ReceiverId == u.UserId) ||
                            (c.SenderId == u.UserId && c.ReceiverId == userId))
                        .OrderByDescending(c => c.SentAt)
                        .FirstOrDefault(),

                    // Unread messages sent TO current user
                    UnreadCount = context.Chats
                        .Count(c =>
                            c.SenderId == u.UserId &&
                            c.ReceiverId == userId &&
                            c.IsRead == false)
                })
                .ToList();

            return Ok(previews);
        }
        [HttpPost("send/{senderId}/{recieverId}")]
        public IActionResult sendMessage (int senderId , int recieverId, [FromBody] string message)
        {
            var chat = new Chat { Message = message, SenderId = senderId, ReceiverId = recieverId };
            context.Chats.Add(chat);
            context.SaveChanges();
            return Ok();
        }
    }
}
public class ChatPreview
{
    public int UserId { get; set; }

    public string Username { get; set; }

    public string DisplayName { get; set; }

    public Chat? LastMessage { get; set; }

    public int UnreadCount { get; set; }
}
public class LoginReq
{
    public string Username { get; set; }
    public string Password { get; set; }
}