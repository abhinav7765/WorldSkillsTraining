using System.Text;

namespace SyncedLogin
{
    public partial class Form1 : Form
    {
        public Form1()
        {
            InitializeComponent();
        }

        private void Form1_Load(object sender, EventArgs e)
        {
            textBox1.PlaceholderText = "Username";
            textBox2.PlaceholderText = "Password";
        }

        private async void button1_Click(object sender, EventArgs e)
        {
            var client = new HttpClient();
            var request = new HttpRequestMessage(HttpMethod.Post, "http://localhost:5294/login");
            var content = new StringContent($@"{{""username"": ""{textBox1.Text}"" ,  ""password"":""{textBox2.Text}""}}",
                null,
                "application/json");
            request.Content = content;
            var response = await client.SendAsync(request);
            if (!response.IsSuccessStatusCode)
            {
                MessageBox.Show("Login failed");
                return;
            }
            else
            {
               
                request = new HttpRequestMessage(HttpMethod.Post, $"http://localhost:5294/api/AndroidWindowInteraction/notification/{textBox1.Text}");

                content = new StringContent(
            "\"Logged in on Windows\"",
             Encoding.UTF8,
                "application/json"
);
                request.Content = content;
                response = await client.SendAsync(request);
                if (!response.IsSuccessStatusCode)
                {
                    MessageBox.Show("Notfication failed");
                    return;
                }
                MessageBox.Show("Login Successful");
            }

        }
    }
}
