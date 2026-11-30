using System.ComponentModel;
using System.Data;
using System.Text;
using System.Text.Json;

namespace ProductManagement
{
    public partial class Form1 : Form
    {
        HttpClient client = new HttpClient();
        List<Product> Ogproducts;

        public Form1()
        {
            InitializeComponent();
            client.BaseAddress = new Uri("http://localhost:5070");
            var base64credential = Convert.ToBase64String(Encoding.UTF8.GetBytes("staff:WSA2025"));
            client.DefaultRequestHeaders.Add("Authorization", "Basic "+ base64credential);
        }

        private async void Form1_Load(object sender, EventArgs e)
        {
            textBox1.TextChanged += textBox1_TextChanged;

            Ogproducts = await GetProducts();
            if(Ogproducts == null) { MessageBox.Show("Error Getting Data from server"); return; }
            dataGridView1.AutoSizeColumnsMode = DataGridViewAutoSizeColumnsMode.Fill;
            LoadDatagrid(Ogproducts);
            var edit = new DataGridViewButtonColumn();
            edit.Name = "Edit";
            edit.Text = "Edit";
            edit.UseColumnTextForButtonValue = true;
            var delete = new DataGridViewButtonColumn();
            delete.Name = "Delete";
            delete.Text = "Delete";
            delete.UseColumnTextForButtonValue = true;
            dataGridView1.Columns.AddRange([edit, delete]);
        }

        private void LoadDatagrid(List<Product> products)
        {
            //dataGridView1.DataSource = null;
            var dt = new DataTable();
            var pId = new DataColumn("Id", typeof(Guid));
            var active = new DataColumn("Active", typeof(string));
            var pName = new DataColumn("ProductName", typeof(string));
            var cat = new DataColumn("Category", typeof(string));
            var price = new DataColumn("Price", typeof(decimal));
            var cost = new DataColumn("Cost", typeof(decimal));

            dt.Columns.AddRange([pId, active, pName, cat, price, cost]);
            foreach (var i in products)
            {
                dt.Rows.Add(i.ProductId, i.Active ? "Yes" : "No", i.ProductName, i.Category, i.Price, i.Cost);
            }
            dataGridView1.DataSource = dt;
            dataGridView1.Columns["Id"].Visible = false;

        }
        private async Task<List<Product>> GetProducts()
        {

            var response = await client.GetAsync("/api/products");
           
               MessageBox.Show(response.ReasonPhrase);
            if (response.IsSuccessStatusCode != true) { return null; }
            var json = await response.Content.ReadAsStringAsync();

            var products = JsonSerializer.Deserialize<List<Product>>(json, new JsonSerializerOptions { PropertyNameCaseInsensitive = true });
            return products;
        }

        private void textBox1_TextChanged(object sender, EventArgs e)
        {
            var query = textBox1.Text.Trim().ToLower();
            var p = Ogproducts.Where(i => i.ProductName.ToLower().Contains(query) || i.Category.ToLower().Contains(query)).ToList();
            LoadDatagrid(p);

        }

        private async void button1_Click(object sender, EventArgs e)
        {
            var add = new AddEdit("add", null);
            var res = add.ShowDialog();
            if( DialogResult.OK == res )
            {
                Ogproducts =await GetProducts();
                LoadDatagrid(Ogproducts);
            }

        }

        private async void dataGridView1_CellContentClick(object sender, DataGridViewCellEventArgs e)
        {
            if (e.RowIndex < 0) return;
            if (dataGridView1.Columns[e.ColumnIndex].Name == "Edit")
            {
                var id = (Guid)dataGridView1.Rows[e.RowIndex].Cells["Id"].Value;
                var edit = new AddEdit("edit", id);
              var res=  edit.ShowDialog();
                if (DialogResult.OK == res)
                {
                    Ogproducts = await GetProducts();
                    LoadDatagrid(Ogproducts);
                }
            }
            if (dataGridView1.Columns[e.ColumnIndex].Name == "Delete")
            {
                var id = (Guid)dataGridView1.Rows[e.RowIndex].Cells["Id"].Value;
                var name = (string)dataGridView1.Rows[e.RowIndex].Cells["ProductName"].Value;
                var res = MessageBox.Show($"Do you want to delete Product \n {id} : {name} ?", "Warning", MessageBoxButtons.YesNo
                    , MessageBoxIcon.Exclamation);
                if (res == DialogResult.Yes)
                {
                    var response = await client.DeleteAsync($"/api/products/{id}");
                    if (!response.IsSuccessStatusCode) { MessageBox.Show("Server is offline"); return; }
                    Ogproducts = await GetProducts();
                    LoadDatagrid(Ogproducts);
                }
                
            }
        }
    }
}
