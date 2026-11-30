using System.Text.Json;

namespace PostsApp
{
    public partial class Form1 : Form
    {
        public Form1()
        {
            InitializeComponent();
        }

        private async void button1_Click(object sender, EventArgs e)
        {
            var client = new HttpClient();
            var response = await client.GetAsync("https://dummyjson.com/posts");
            if (!response.IsSuccessStatusCode) { MessageBox.Show(response.ReasonPhrase); return; }
            var json = await response.Content.ReadAsStringAsync();
            var posts = JsonSerializer.Deserialize<Posts>(json, new JsonSerializerOptions { PropertyNameCaseInsensitive = true });
            if (posts != null) { loadPosts(posts.posts); }

        }
        private void loadPosts(List<Post> posts)
        {
            //tableLayoutPanel1.Controls.Clear();
            //tableLayoutPanel1.RowStyles.Clear();
            //tableLayoutPanel1.ColumnStyles.Clear();
            var chuckedPosts = posts.Chunk(3).ToList();
            //MessageBox.Show(chuckedPosts[0][0].tags[0]);
            tableLayoutPanel1.RowCount = chuckedPosts.Count();
            //tableLayoutPanel1.ColumnCount = 5;
            //tableLayoutPanel1.ColumnStyles.Clear();
            var padding = new Padding(10);
            //for (int i = 0; i < 5; i++)
            //{
            //    tableLayoutPanel1.ColumnStyles.Add(
            //        new ColumnStyle(SizeType.Percent, 30f)
            //    );
            //}

            //for (int i = 0; i < tableLayoutPanel1.RowCount; i++)
            //{
            //    tableLayoutPanel1.RowStyles.Add(
            //        new RowStyle(SizeType.AutoSize)
            //    );
            //}
            foreach (var item in chuckedPosts)
            {
                foreach (var it in item)
                {

                    var flow = new FlowLayoutPanel();
                    flow.FlowDirection = FlowDirection.TopDown;
                    //flow.Width = 200;
                    flow.BackColor = Color.LightGray;
                    flow.Dock = DockStyle.Fill;
                    flow.AutoSize = true;
                    flow.Padding = padding;
                    var title = new Label();
                    title.Text = it.title;
                    var body = new Label();
                    body.Text = it.body;
                    title.AutoSize = true;
                    body.AutoSize = true;
                    title.Font = new Font(FontFamily.GenericMonospace, 16, FontStyle.Bold);

                    var filler = new Panel();
                    filler.AutoSizeMode = AutoSizeMode.GrowAndShrink;
                    filler.Dock = DockStyle.Fill;
                    filler.Height = 20;

                    filler.MinimumSize = new Size(0, 0);
                    var hashtags = new Label();
                    hashtags.Text = $"Tags : #{string.Join("#", it.tags)}";
                    hashtags.AutoSize = true;

                    var reactions = new FlowLayoutPanel();
                    reactions.AutoSize = true;
                    var like = new Label();
                    like.AutoSize = true;
                    like.Text = $"👍 {it.reactions.likes}";
                    var dislikes = new Label();
                    dislikes.AutoSize = true;
                    dislikes.Text = $"👎 {it.reactions.dislikes}";
                    var views = new Label();
                    views.AutoSize = true;
                    views.Text = $"👁️ {it.views}";
                    reactions.Controls.AddRange([like, dislikes, views]);
                    flow.Click += CardClick;
                    title.Click += CardClick;
                    body.Click += CardClick;
                    filler.Click += CardClick;
                    hashtags.Click += CardClick;
                    reactions.Click += CardClick;
                    flow.Tag = it.userId;
                    flow.Controls.AddRange([title, body, filler, hashtags, reactions]);
                    tableLayoutPanel1.Controls.Add(flow);
                }
            }


        }

        private void CardClick(object sender, EventArgs e)
        {
            Control control = (Control)sender;
            while (control != null && control.Tag == null)
            {
                control = control.Parent;
            }

            if (control?.Tag != null)
            {
                var userId = (int)control.Tag;
                var form = new Form2(userId);
                if (form.ShowDialog() == DialogResult.OK)
                {
                    MessageBox.Show("Returned Ok from User Page");
                }
            }

        }

        private void button2_Click(object sender, EventArgs e)
        {
            var form = new BarGraph();
            form.ShowDialog();
        }
    }

}
