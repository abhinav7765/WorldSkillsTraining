using System.Runtime.ConstrainedExecution;

namespace LuckyDrawCampaign
{
    public partial class Form1 : Form
    {
        Models.AppDbContext context = new Models.AppDbContext();
        public Form1()
        {
            InitializeComponent();
        }

        private void Form1_Load(object sender, EventArgs e)
        {
            var data = context.LuckyDrawCampaigns.Select(u => new
            {
                id = u.CampaignId,
                name = u.CampaignName,
                amountPerDraw = $"Every €{u.AmountPerDraw}",
                startDate = u.StartDate,
                endDate = u.EndDate,
                carTypes = string.Join(",", u.LuckyDrawPrizeCarTypes.Select(u => $"{u.CarType.Name} ({u.WinningProbability}%)").ToList()),
                Status = u.IsActive ? "Active" : "Inactive"
            }).ToList();
            dataGridView1.DataSource = data;
            dataGridView1.Columns["id"].Visible = false;
            dataGridView1.MultiSelect = false;
            dataGridView1.SelectionMode = DataGridViewSelectionMode.FullRowSelect;
            dataGridView1.AutoSizeColumnsMode = DataGridViewAutoSizeColumnsMode.Fill;
        }

        private void button1_Click(object sender, EventArgs e)
        {
            var form = new AddEditCampaign(null);
            if (DialogResult.OK == form.ShowDialog())
            {
                Form1_Load(null, null);
            }
        }

   

        private void dataGridView1_CellDoubleClick(object sender, DataGridViewCellEventArgs e)
        {
            if (e.RowIndex < 0) return;
            var id = (int)dataGridView1.Rows[e.RowIndex].Cells["id"].Value;
            var form = new AddEditCampaign(id);
            if(form.ShowDialog() == DialogResult.OK)
            {
                MessageBox.Show("Campaign Updated");
                Form1_Load(null, null);
            }
        }
        //        Display columns: Campaign Name, Amount Per Draw, Start Date, End Date, Prize Car Types,
        //Status.
        //▪ Display prize car types as comma-separated list with probabilities(e.g., "ZEV1 (5%), ZEVX (3%)").
        //▪ Show status as "Active" or "Inactive" based on IsActive field.
        //▪ Implement toolbar buttons:
        //- Add New Campaign
        //- Edit Campaign (edit selected campaign)
        //- Delete Campaign(delete selected campaign with confirmation)
        //▪ Support double-click on a row to edit that campaign
    }
}
