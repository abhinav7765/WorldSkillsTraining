using System.Text;
using System.Text.Json;

namespace ProductManagement
{
    public partial class AddEdit : Form
    {
        string tag;
        Guid? id;
        Product product;
        HttpClient client = new HttpClient();
        public AddEdit(string tag, Guid? id)
        {
            InitializeComponent();
            client.BaseAddress = new Uri("http://localhost:5070");
            this.tag = tag;
            if (tag == "edit")
            {
                this.id = id;
            }
        }

        private async void AddEdit_Load(object sender, EventArgs e)
        {
            if (tag == "edit")
            {
              var response =  await  client.GetAsync($"/api/products/{id}");
                if (!response.IsSuccessStatusCode) { MessageBox.Show("Server is offline"); return; }
                var json = await response.Content.ReadAsStringAsync();

                this.product = JsonSerializer.Deserialize<Product>(json, new JsonSerializerOptions { PropertyNameCaseInsensitive = true });
                iCat.SelectedItem = product.Category;
                iPname.Text = product.ProductName;
                iPrice.Value = product.Price;
                iCost.Value = product.Cost;
                iDate.Value = product.IntroducedDate.ToDateTime(TimeOnly.MinValue);
                iActive.Checked = product.Active;
                iSeasonal.Checked = product.Seasonal;
                iDescription.Text = product.Description;
            }
        }

        private void btnCancel_Click(object sender, EventArgs e)
        {
            DialogResult = DialogResult.Cancel;
            this.Close();
        }

        private async void btnsave_Click(object sender, EventArgs e)
        {
            if(iCat.SelectedItem == null ||  string.IsNullOrWhiteSpace(iPname.Text) ) { MessageBox.Show("Please fill all fields"); return; }
            if(iPrice.Value  < iCost.Value) { MessageBox.Show("Cost can not be less than price"); return; }
            if (tag == "edit")
            {
                product.Category = (string)iCat.SelectedItem;
                product.ProductName = iPname.Text;
                product.Price = iPrice.Value;
                product.Cost = iCost.Value;
                product.IntroducedDate = DateOnly.FromDateTime(iDate.Value);
                product.Active = iActive.Checked;
                product.Seasonal = iSeasonal.Checked;
                product.Description = iDescription.Text;

                var json = JsonSerializer.Serialize(product);
                var req = new StringContent(json, Encoding.UTF8, "Application/json");
                var response = await client.PutAsync($"/api/products/{product.ProductId}", req);
                if (response.IsSuccessStatusCode)
                {
                    MessageBox.Show("Product Update Successfully");
                    DialogResult = DialogResult.OK;
                    this.Close();
                }else
                {
                    MessageBox.Show($"Error Updating , Error : { await response.Content.ReadAsStringAsync()}");
                }
            }
            else
            {
                var p = new Product();
                p.Category = (string)iCat.SelectedItem;
                p.ProductName = iPname.Text;
                p.Price = iPrice.Value;
                p.Cost = iCost.Value;
                p.IntroducedDate = DateOnly.FromDateTime(iDate.Value);
                p.Active = iActive.Checked;
                p.Seasonal = iSeasonal.Checked;
                p.Description = iDescription.Text;


                var json = JsonSerializer.Serialize(p);
                var req = new StringContent(json, Encoding.UTF8, "Application/json");
                var response = await client.PostAsync($"/api/products", req);
                if (response.IsSuccessStatusCode)
                {
                    MessageBox.Show("Product Addedd Successfully");
                    DialogResult = DialogResult.OK;
                    this.Close();
                }
                else
                {
                    MessageBox.Show($"Error Updating , Error : {await response.Content.ReadAsStringAsync()}");
                }
            }
        }
    }
}
