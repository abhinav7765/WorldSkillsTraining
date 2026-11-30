using Belle_Croissant_Lyonnais.Models;

namespace Belle_Croissant_Lyonnais
{
    public partial class Form1 : Form
    {
        AppDbContext context = new AppDbContext();
        public Form1()
        {
            InitializeComponent();
        }
        private void Form1_Load(object sender, EventArgs e)
        {
            dataGridView1.MultiSelect = false;
            dataGridView1.AutoSizeColumnsMode = DataGridViewAutoSizeColumnsMode.Fill;

            LoadData();
            var col1 = new DataGridViewButtonColumn();
            col1.Name = "Edit";
            col1.Text = "Edit";
            col1.UseColumnTextForButtonValue = true;
            var col2 = new DataGridViewButtonColumn();
            col2.Name = "Delete";
            col2.Text = "Delete";
            col2.UseColumnTextForButtonValue = true;
            dataGridView1.Columns.AddRange([col1, col2]);
        }

        private void LoadData()
        {
            var data = context.Promotions.Select(u => new
            {
                u.PromotionId,
                u.PromotionName,
                u.DiscountType,
                u.DiscountValue,
                u.ApplicableProducts,
                u.StartDate,
                u.EndDate,
                u.MinimumOrderValue,
                u.Priority
            }).OrderByDescending(u => u.Priority).ToList();
            dataGridView1.DataSource = data;
            dataGridView1.Columns["PromotionId"].Visible = false;
            dataGridView1.Columns["PromotionName"].HeaderText = "Product Name";
            dataGridView1.Columns["DiscountType"].HeaderText = "Discount Type";
            dataGridView1.Columns["DiscountValue"].HeaderText = "Discount Value";
            dataGridView1.Columns["ApplicableProducts"].HeaderText = "Applicable Products";
            dataGridView1.Columns["StartDate"].HeaderText = "Start Date";
            dataGridView1.Columns["EndDate"].HeaderText = "End Date";
            dataGridView1.Columns["MinimumOrderValue"].HeaderText = "Minumum Order Value";
            

        }
        private void button1_Click(object sender, EventArgs e)
        {
            var form = new PromotionAddEdit(null);
            if (form.ShowDialog() == DialogResult.OK)
            {
                MessageBox.Show("Promotion Added Successfully");
                LoadData();
            }
        }

        private void dataGridView1_CellContentClick(object sender, DataGridViewCellEventArgs e)
        {
            if (e.RowIndex < 0) return;
            if (dataGridView1.Columns[e.ColumnIndex].Name == "Edit")
            {
                var id = (int?)dataGridView1.Rows[e.RowIndex].Cells["PromotionId"].Value ?? null;
                var form = new PromotionAddEdit(id);
                if (form.ShowDialog() == DialogResult.OK)
                {
                    MessageBox.Show("Promotion Updated Successfully");
                    LoadData();
                }
            }
            else if (dataGridView1.Columns[e.ColumnIndex].Name == "Delete")
            {
                var id = (int?)dataGridView1.Rows[e.RowIndex].Cells["PromotionId"].Value ?? null;
                if (id!= null)
                {
                    var promotion = context.Promotions.Find(id);
                    if(promotion == null) { MessageBox.Show("Promotion not found."); return;  }
                   var d =  MessageBox.Show($"Are you to delete  promotion : {promotion.PromotionName}?", "Delete Promotion", MessageBoxButtons.OKCancel, MessageBoxIcon.Exclamation);

                if (d == DialogResult.OK)
                    {
                        context.Promotions.Remove(promotion);
                        context.SaveChanges();
                        LoadData();
                    }
                }

            }
            else return;
        }
    }
}
