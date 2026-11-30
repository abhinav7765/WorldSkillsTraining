using System;
using System.Collections.Generic;

namespace ChatsAPI.Models;

public partial class User
{
    public int UserId { get; set; }

    public string Username { get; set; } = null!;

    public string? DisplayName { get; set; }

    public DateTime? CreatedAt { get; set; }

    public string? Password { get; set; }

    public virtual ICollection<Chat> ChatReceivers { get; set; } = new List<Chat>();

    public virtual ICollection<Chat> ChatSenders { get; set; } = new List<Chat>();
}
