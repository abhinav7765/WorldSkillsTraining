using System.Data;
using System.Text.Json;

namespace OrderManagement
{
    public partial class Form1 : Form
    {
     public static  HttpClient client = new HttpClient();
        List<Order> OgOrders;

        public Form1()
        {
            InitializeComponent();
            client.BaseAddress = new Uri("http://localhost:5070");
        }

        private async void Form1_Load(object sender, EventArgs e)
        {
            textBox1.TextChanged += textBox1_TextChanged;

            OgOrders = await GetOrders();
            dataGridView1.AutoSizeColumnsMode = DataGridViewAutoSizeColumnsMode.Fill;
            LoadDatagrid(OgOrders);
            var detail = new DataGridViewButtonColumn();
            detail.Name = "detail";
            detail.Text = "View Details";
            detail.UseColumnTextForButtonValue = true;

            dataGridView1.Columns.Add(detail);
        }

        private void LoadDatagrid(List<Order> orders)
        {
            //dataGridView1.DataSource = null;
            var dt = new DataTable();
            var pId = new DataColumn("Id", typeof(Guid));
            var active = new DataColumn("CustomerName", typeof(string));
            var pName = new DataColumn("Date", typeof(DateTime));
            var cat = new DataColumn("TotalAmount", typeof(decimal));
            var price = new DataColumn("Status", typeof(string));

            dt.Columns.AddRange([pId, active, pName, cat, price]);
            foreach (var i in orders)
            {
                dt.Rows.Add(i.id, i.name, i.date, i.tAmount, OrderStatus[i.status]);
            }
            dataGridView1.DataSource = dt;

        }
        private async Task<List<Order>> GetOrders()
        {

            var response = await client.GetAsync("/api/orders");
            if (response.IsSuccessStatusCode != true) { MessageBox.Show("Server is Offline"); return null; }
            var json = await response.Content.ReadAsStringAsync();
            var orders = JsonSerializer.Deserialize<List<Order>>(json, new JsonSerializerOptions { PropertyNameCaseInsensitive = true });
            return orders;
        }

        private void textBox1_TextChanged(object sender, EventArgs e)
        {
            var query = textBox1.Text.Trim().ToLower();
            var p = OgOrders.Where(i => i.name.ToLower().Contains(query)
            || i.id.ToString().ToLower().Contains(query)
            || i.date.ToString().ToLower().Contains(query)).ToList();
            LoadDatagrid(p);

        }

        public static Dictionary<int, string> OrderStatus = new Dictionary<int, string> { { 1, "Pending" } ,
            { 2 , "Processing"},
            { 3 , "Completed" },
            { 4  , "Cancelled" } };

        private async void dataGridView1_CellContentClick_1(object sender, DataGridViewCellEventArgs e)
        {
            if (e.RowIndex < 0) return;
            if (dataGridView1.Columns[e.ColumnIndex].Name == "detail")
            {
                var id = (Guid)dataGridView1.Rows[e.RowIndex].Cells["Id"].Value;
                var details = new ViewDetails( id);
                var res = details.ShowDialog();
                if (DialogResult.OK == res)
                {
                    OgOrders = await GetOrders();
                    LoadDatagrid(OgOrders);
                }
            }
         
        }
    }
}
