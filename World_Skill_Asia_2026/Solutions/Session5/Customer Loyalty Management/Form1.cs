using Customer_Loyalty_Management.Models;
using Microsoft.EntityFrameworkCore.Metadata.Internal;
using System.Data;
using System.DirectoryServices.ActiveDirectory;
using static System.Windows.Forms.VisualStyles.VisualStyleElement.ListView;

namespace Customer_Loyalty_Management
{
    public partial class Form1 : Form
    {
        AppDbContext context = new AppDbContext();
        DataTable dt;
        int _currentPage = 0;
         int currentPage = 0;
        string query = "";
        int MaxPage = 1;

        public static string MembershipStatusText (int status){
            switch (status )
            {
                case 1: return ("Basic");
                case 2: return ("Silver");
                case 3: return ("Gold");
                default: return ("Invalid Status");
            }
  
            }
        public Form1()
        {
            InitializeComponent();
            button1.Click += button1_Click;
            button2.Click += button2_Click;
        }

        private void dataGridView1_CellContentClick(object sender, DataGridViewCellEventArgs e)
        {
            if (e.RowIndex < 0) return;
            var id = (Guid)dataGridView1.Rows[e.RowIndex].Cells["Id"].Value;
            var form = new UserDetail(id);
           if(DialogResult.OK== form.ShowDialog()) { LoadData(query); }
        }
        public void LoadData(string query)
        {
            var AllData = context.Accounts.Where(i => i.FirstName.Contains(query) ||
            i.LastName.Contains(query) || i.Email.Contains(query))
                .Select(u => new
                {
                    u.AccountId,
                    u.FirstName,
                    u.LastName,
                    u.Email,
                    u.MembershipStatus,
                    u.LoyaltyProgram.Points,
                    totalSpending = u.Orders.Sum(a => a.TotalAmount)
                }).ToList();
            MaxPage = AllData.Count / 10;
            var data = AllData.Skip(10 * currentPage).Take(10);
            dt.Clear();

            foreach (var item in data)
            {
                dt.Rows.Add(item.FirstName, item.LastName, item.Email, MembershipStatusText(item.MembershipStatus), item.Points, item.totalSpending, item.AccountId);
            }
            label1.Text = $"Page {currentPage + 1} out of {MaxPage + 1}";
            if (currentPage == 0) { button1.Enabled = false; } else button1.Enabled = true;
            if (currentPage == MaxPage) { button2.Enabled = false; } else button2.Enabled = true; 
        }

        private void Form1_Load(object sender, EventArgs e)
        {
            textBox1.PlaceholderText = "Search by  name or emai";
            dataGridView1.SelectionMode = DataGridViewSelectionMode.FullRowSelect;
            dataGridView1.MultiSelect = false;
            dt = new DataTable();
            dt.Columns.Add("FirstName", typeof(string));
            dt.Columns.Add("LastName", typeof(string));
            dt.Columns.Add("Email", typeof(string));
            dt.Columns.Add("MembershipStatus", typeof(string));
            dt.Columns.Add("LoyaltyPoints", typeof(string));
            dt.Columns.Add("totalSpending", typeof(string));
            dt.Columns.Add("Id", typeof(Guid));
            dataGridView1.DataSource = dt;
            dataGridView1.Columns["Id"].Visible = false;
            LoadData(query);
        }

        private void textBox1_TextChanged(object sender, EventArgs e)
        {
            query = textBox1.Text.Trim();
            currentPage = 0;
            LoadData(query);
        }

        private void button1_Click(object sender, EventArgs e)
        {
            currentPage--;
            LoadData(query);
        }

        private void button2_Click(object sender, EventArgs e)
        {
            currentPage ++ ;
            LoadData(query);
        }
    }
}
