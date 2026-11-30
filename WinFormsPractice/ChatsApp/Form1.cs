using System.Text;
using System.Text.Json;

namespace ChatsApp
{
    public partial class Form1 : Form
    {
        HttpClient client = new HttpClient();

        User user;
        User SelectedUser;

        System.Windows.Forms.Timer pollTimer = new();

        public Form1()
        {
            InitializeComponent();
        }

        private async void button1_Click(object sender, EventArgs e)
        {
            button1.Enabled = false;

            try
            {
                var req = new LoginReq
                {
                    Username = textBox1.Text.Trim(),
                    Password = textBox2.Text.Trim()
                };

                var json = JsonSerializer.Serialize(req);

                var body = new StringContent(
                    json,
                    Encoding.UTF8,
                    "application/json");

                var response = await client.PostAsync(
                    "https://localhost:7126/api/Chats/login",
                    body);

                if (response.StatusCode == System.Net.HttpStatusCode.NoContent)
                {
                    MessageBox.Show("Invalid Credentials");
                    return;
                }

                json = await response.Content.ReadAsStringAsync();

                user = JsonSerializer.Deserialize<User>(
                    json,
                    new JsonSerializerOptions
                    {
                        PropertyNameCaseInsensitive = true
                    });

                panel1.Visible = false;
                panel2.Visible = true;

                await LoadChatList();

                // START POLLING
                pollTimer.Interval = 5000;
                pollTimer.Tick += PollTimer_Tick;
                pollTimer.Start();
            }
            catch (Exception ex)
            {
                MessageBox.Show(ex.Message);
            }

            button1.Enabled = true;
        }

        private async void PollTimer_Tick(object sender, EventArgs e)
        {
            try
            {
                await LoadChatList();

                if (SelectedUser != null)
                {
                    await LoadCurrentChat();
                }
            }
            catch
            {
            }
        }

        private async Task LoadChatList()
        {
            var response = await client.GetStringAsync(
                $"https://localhost:7126/api/Chats/previews/{user.UserId}");

            var chats = JsonSerializer.Deserialize<List<ChatPreview>>(
                response,
                new JsonSerializerOptions
                {
                    PropertyNameCaseInsensitive = true
                });

            flowLayoutPanel1.Controls.Clear();

            foreach (var item in chats)
            {
                // MAIN PANEL
                var panel = new Panel();
                panel.Width = flowLayoutPanel1.ClientSize.Width - 25;
                panel.Height = 75;
                panel.BackColor = Color.White;
                panel.BorderStyle = BorderStyle.FixedSingle;
                panel.Margin = new Padding(3);
                panel.Cursor = Cursors.Hand;
                panel.Tag = item;

                // NAME
                var lblName = new Label();
                lblName.Text = item.DisplayName;
                lblName.Font = new Font("Segoe UI", 10, FontStyle.Bold);
                lblName.Location = new Point(10, 8);
                lblName.AutoSize = true;
                lblName.Tag = item;
                lblName.Cursor = Cursors.Hand;

                // LAST MESSAGE
                var lblMessage = new Label();

                lblMessage.Text = item.LastMessage?.Message ?? "";

                lblMessage.Font = new Font("Segoe UI", 9);

                lblMessage.ForeColor = Color.Gray;

                lblMessage.Location = new Point(10, 35);

                lblMessage.MaximumSize =
                    new Size(panel.Width - 80, 0);

                lblMessage.AutoSize = true;

                lblMessage.Tag = item;

                lblMessage.Cursor = Cursors.Hand;

                // UNREAD BADGE
                if (item.UnreadCount > 0)
                {
                    var lblUnread = new Label();

                    lblUnread.Text = item.UnreadCount.ToString();

                    lblUnread.BackColor = Color.Green;
                    lblUnread.ForeColor = Color.White;

                    lblUnread.Font =
                        new Font("Segoe UI", 8, FontStyle.Bold);

                    lblUnread.Size = new Size(50, 24);

                    lblUnread.TextAlign =
                        ContentAlignment.MiddleCenter;

                    lblUnread.Location =
                        new Point(panel.Width - 35, 25);

                    panel.Controls.Add(lblUnread);
                }

                panel.Click += ChatTile_Click;
                lblName.Click += ChatTile_Click;
                lblMessage.Click += ChatTile_Click;

                panel.Controls.Add(lblName);
                panel.Controls.Add(lblMessage);

                flowLayoutPanel1.Controls.Add(panel);
            }
        }

        private async void ChatTile_Click(object sender, EventArgs e)
        {
            ChatPreview preview = null;

            if (sender is Panel p)
            {
                preview = (ChatPreview)p.Tag;
            }

            if (sender is Label l)
            {
                preview = (ChatPreview)l.Tag;
            }

            SelectedUser = new User
            {
                UserId = preview.UserId,
                DisplayName = preview.DisplayName
            };

            label4.Text = preview.DisplayName;

            label3.Visible = false;
            panel3.Visible = true;

            await LoadCurrentChat();
        }

        private async Task LoadCurrentChat()
        {
            var response = await client.GetStringAsync(
                $"https://localhost:7126/api/Chats/{user.UserId}/{SelectedUser.UserId}");

            var chats = JsonSerializer.Deserialize<List<Chat>>(
                response,
                new JsonSerializerOptions
                {
                    PropertyNameCaseInsensitive = true
                });

            flowLayoutPanel2.Controls.Clear();

            foreach (var item in chats)
            {
                bool isMine = item.SenderId == user.UserId;

                // MESSAGE LABEL
                var lbl = new Label();

                lbl.AutoSize = true;

                lbl.MaximumSize = new Size(250, 0);

                lbl.Padding = new Padding(10);

                lbl.Margin = new Padding(0);

                lbl.Font = new Font("Segoe UI", 10);

                lbl.Text = item.Message;

                lbl.BackColor =
                    isMine
                    ? Color.LightGreen
                    : Color.LightBlue;

                lbl.ForeColor = Color.Black;

                // CONTAINER
                var container = new Panel();

                container.Width =
                    flowLayoutPanel2.ClientSize.Width - 25;

                container.Height =
                    lbl.PreferredHeight + 20;

                container.Margin = new Padding(3);

                if (isMine)
                {
                    lbl.Location = new Point(
                        container.Width - lbl.PreferredWidth - 15,
                        5);
                }
                else
                {
                    lbl.Location = new Point(5, 5);
                }

                container.Controls.Add(lbl);

                flowLayoutPanel2.Controls.Add(container);
            }

            if (flowLayoutPanel2.Controls.Count > 0)
            {
                flowLayoutPanel2.ScrollControlIntoView(
                    flowLayoutPanel2.Controls[
                        flowLayoutPanel2.Controls.Count - 1]);
            }
        }

        private async void button2_Click(object sender, EventArgs e)
        {
            button2.Enabled = false;

            try
            {
                var message = textBox3.Text.Trim();

                if (message.IsWhiteSpace())
                    return;

                var json = JsonSerializer.Serialize(message);

                var body = new StringContent(
                    json,
                    Encoding.UTF8,
                    "application/json");

                await client.PostAsync(
                    $"https://localhost:7126/api/Chats/send/{user.UserId}/{SelectedUser.UserId}",
                    body);

                textBox3.Clear();

                await LoadCurrentChat();

                await LoadChatList();
            }
            catch (Exception ex)
            {
                MessageBox.Show(ex.Message);
            }

            button2.Enabled = true;
        }

        private void Form1_Load(object sender, EventArgs e)
        {
            flowLayoutPanel1.FlowDirection =
                FlowDirection.TopDown;

            flowLayoutPanel1.WrapContents = false;

            flowLayoutPanel1.AutoScroll = true;

            flowLayoutPanel2.FlowDirection =
                FlowDirection.BottomUp;

            flowLayoutPanel2.WrapContents = false;

            flowLayoutPanel2.AutoScroll = true;

            flowLayoutPanel2.Padding = new Padding(5);

            panel2.Visible = false;
        }
    }

    public class LoginReq
    {
        public string Username { get; set; }

        public string Password { get; set; }
    }

    public class User
    {
        public int UserId { get; set; }

        public string Username { get; set; }

        public string DisplayName { get; set; }

        public DateTime? CreatedAt { get; set; }

        public string Password { get; set; }
    }

    public class Chat
    {
        public int ChatId { get; set; }

        public int SenderId { get; set; }

        public int ReceiverId { get; set; }

        public string Message { get; set; }

        public DateTime? SentAt { get; set; }

        public bool? IsRead { get; set; }
    }

    public class ChatPreview
    {
        public int UserId { get; set; }

        public string Username { get; set; }

        public string DisplayName { get; set; }

        public Chat LastMessage { get; set; }

        public int UnreadCount { get; set; }
    }
}