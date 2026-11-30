using Belle_Croissant_Lyonnais.Models;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Text;
using System.Windows.Forms;
using static System.Runtime.InteropServices.JavaScript.JSType;

namespace Belle_Croissant_Lyonnais
{
    public partial class ConflictResolutionWizard : Form
    {
        AppDbContext context = new AppDbContext();
       public Promotion promo;
        List<Conflict> conflicts = new List<Conflict>();
        Conflict SelectedConflict;

        private bool _isResolved;

        bool IsResolved
        {
            get => _isResolved;

            set
            {
                _isResolved = value;
                label13.Visible = value;
            }
        }
        int step = 1;
        public ConflictResolutionWizard(Promotion promotion)
        {
            InitializeComponent();
            this.promo = promotion;

        }
        private void LoadPanel4()
        {
            dateTimePicker1.Value = promo.StartDate.ToDateTime(TimeOnly.MinValue);
            dateTimePicker2.Value = promo.EndDate.ToDateTime(TimeOnly.MinValue);
            label16.Text = $"Current Date Range: {promo.StartDate} - {promo.EndDate}";
            var products = promo.ApplicableProducts.Split(",");
            checkedListBox1.DataSource = products;
        }

        private void ConflictResolutionWizard_Load(object sender, EventArgs e)
        {

            PanelNavigation();

            conflicts = FindConflict(promo);
            richTextBox1.Clear();


            richTextBox1.Rtf =
        $@"{{\rtf1\ansi
        \b Name:\b0 {promo.PromotionName}\line
        \b Discount:\b0 {promo.DiscountType} {promo.DiscountValue}\line
        \b Products:\b0 {promo.ApplicableProducts}\line
        \b Date Range:\b0 {promo.StartDate} - {promo.EndDate}\line
        \b Priority:\b0 {promo.Priority}
        }}";
            richTextBox1.ReadOnly = true;

            LoadPanel1();


        }

        private void LoadPanel2()
        {
            richTextBox3.Rtf =
        $@"{{\rtf1\ansi
\b Name:\b0 {SelectedConflict.ExistingPromotion}\line
\b Products:\b0 {SelectedConflict.ConflictingProduct}\line
\b Date Range:\b0 {SelectedConflict.StartDate} - {SelectedConflict.EndDate}\line
\b Priority:\b0 {SelectedConflict.Priority}
}}";

            label3.Text = promo.PromotionName;
            label4.Text = SelectedConflict.ExistingPromotion;


            DateOnly minDate =
                promo.StartDate < SelectedConflict.StartDate
                ? promo.StartDate
                : SelectedConflict.StartDate;

            DateOnly maxDate =
                promo.EndDate > SelectedConflict.EndDate
                ? promo.EndDate
                : SelectedConflict.EndDate;

            label5.Text = minDate.ToString();
            label6.Text = maxDate.ToString();

            int totalDays =
                (maxDate.ToDateTime(TimeOnly.MinValue)
                - minDate.ToDateTime(TimeOnly.MinValue)).Days;

            if (totalDays == 0) totalDays = 1;

            int width = panel8.Width;

            panel8.Controls.Clear();
            panel9.Controls.Clear();


            Panel top = new Panel();
            top.Height = panel8.Height;
            top.BackColor = Color.Blue;


            Panel bottom = new Panel();
            bottom.Height = panel9.Height;
            bottom.BackColor = Color.Aqua;


            int promoOffset =
                (promo.StartDate.ToDateTime(TimeOnly.MinValue)
                - minDate.ToDateTime(TimeOnly.MinValue)).Days;

            int promoDuration =
                (promo.EndDate.ToDateTime(TimeOnly.MinValue)
                - promo.StartDate.ToDateTime(TimeOnly.MinValue)).Days;


            int confOffset =
                (SelectedConflict.StartDate.ToDateTime(TimeOnly.MinValue)
                - minDate.ToDateTime(TimeOnly.MinValue)).Days;

            int confDuration =
                (SelectedConflict.EndDate.ToDateTime(TimeOnly.MinValue)
                - SelectedConflict.StartDate.ToDateTime(TimeOnly.MinValue)).Days;


            top.Left = (promoOffset * width) / totalDays;
            top.Width = Math.Max((promoDuration * width) / totalDays, 10);

            bottom.Left = (confOffset * width) / totalDays;
            bottom.Width = Math.Max((confDuration * width) / totalDays, 10);

            panel8.Controls.Add(top);
            panel9.Controls.Add(bottom);
        }
        public void PanelNavigation()
        {
            var c = this.Controls.OfType<Panel>().ToList();

            foreach (Panel panel in this.Controls.OfType<Panel>())
            {
                if (panel.Name == $"panel{step}") { panel.Visible = true; } else { panel.Visible = false; }
            }
            if (step == 1) { button2.Enabled = false; IsResolved = false; } else button2.Enabled = true;
            if (step == 4) { button3.Text = "Save Changes"; } else button3.Text = "Next";
        }
        public void LoadPanel1()
        {
            richTextBox2.Rtf = $@"{{\rtf1\ansi
\b Step 1 : Step 1: List of Conflicts\b0\line
The following conflicts were detected. Please select a conflict to resolve and click Next.
}}";

            dataGridView1.DataSource = conflicts;

            dataGridView1.AutoSizeColumnsMode = DataGridViewAutoSizeColumnsMode.Fill;
            dataGridView1.MultiSelect = false;
            dataGridView1.SelectionMode = DataGridViewSelectionMode.FullRowSelect;

        }
        public static List<Conflict> FindConflict(Promotion promo)
        {
            AppDbContext context = new AppDbContext();

            List<Conflict> conflicts = new List<Conflict>();
            var promotions = context.Promotions.Where(u =>
            (u.Priority == promo.Priority && u.PromotionId != promo.PromotionId)
            &&
            (u.StartDate <= promo.EndDate && u.EndDate >= promo.StartDate)).ToList();

            var applicableProducts = promo.ApplicableProducts.Split(",");
            foreach (var item in promotions)
            {
                var ap = item.ApplicableProducts.Split(",");
                foreach (var item1 in applicableProducts)
                {
                    if (ap.Contains(item1))
                    {
                        var c = new Conflict
                        {
                            ExistingPromotion = item.PromotionName,
                            ConflictingProduct = item1,
                            StartDate = item.StartDate,
                            EndDate = item.EndDate,
                            Priority = item.Priority
                        };
                        conflicts.Add(c);
                    }
                }
            }
            return conflicts;
        }

        private void button1_Click(object sender, EventArgs e)
        {
            DialogResult = DialogResult.Cancel;
            this.Close();
        }

        private void button3_Click(object sender, EventArgs e)
        {
          
            if (step == 1)
            {
                Conflict conf;
                try
                {
                    conf = (Conflict)dataGridView1.SelectedRows[0].DataBoundItem;
                }
                catch (Exception ex)
                {
                    { MessageBox.Show("Please Select a conflict to resolve."); return; }
                }
                SelectedConflict = conf;
                LoadPanel2();
            }
            else if (step == 2)
            {
                label9.Text = $"Current Priority : {SelectedConflict.Priority}";
            }
            else if (step == 3)
            {
                LoadPanel4();
            }else if( step == 4)
            {
                if(IsResolved)
                {
                    DialogResult = DialogResult.OK;
                    this.Close();
                }
                else
                {
                    MessageBox.Show("Conflict Not Resolved");
                }
            }
            step++;

            PanelNavigation();
        }

        private void button2_Click(object sender, EventArgs e)
        {
            step--;
            PanelNavigation();
        }


        private void numericUpDown1_ValueChanged(object sender, EventArgs e)
        {
            var pri = (int)numericUpDown1.Value;
            promo.Priority = pri;
            var x = FindConflict(promo).Count;
            if (x < 1) { IsResolved = true; } else IsResolved = false;
        }

        private void checkedListBox1_SelectedIndexChanged(object sender, EventArgs e)
        {
            var p = checkedListBox1.Items.Cast<string>().Where(u => !checkedListBox1.CheckedItems.Contains(u)).ToArray();
            promo.ApplicableProducts = string.Join(",", p);
            if (FindConflict(promo).Count < 1) { IsResolved = true; } else IsResolved = false;
        }

        private void dateTimePicker1_ValueChanged(object sender, EventArgs e)
        {
            var startDate = DateOnly.FromDateTime(dateTimePicker1.Value);
            if (startDate > promo.EndDate) { MessageBox.Show("Start date can not be greater than end date.") ; return; }
                promo.StartDate = startDate;
            if (FindConflict(promo).Count < 1) { IsResolved = true; } else IsResolved = false;
            label16.Text = $"Current Date Range: {promo.StartDate} - {promo.EndDate}";

        }

        private void dateTimePicker2_ValueChanged(object sender, EventArgs e)
        {
            var enddate = DateOnly.FromDateTime(dateTimePicker2.Value);
            if (enddate < promo.StartDate) { MessageBox.Show("End date can not be before  start date."); return; }

            promo.StartDate = enddate;
            if (FindConflict(promo).Count < 1) { IsResolved = true; } else IsResolved = false;
            label16.Text = $"Current Date Range: {promo.StartDate} - {promo.EndDate}";

        }
    }
}
 public class Conflict
{
  public  string? ExistingPromotion { get; set; }
public string? ConflictingProduct { get; set; }
public DateOnly  StartDate { get; set; }
public DateOnly EndDate { get; set; }
    public int Priority { get; set; }
    //public string Summary { get{;
    //        return $"Existing  Promotion Name : {ExistingPromotion} \n Conflicting Product : {ConflictingProduct} \nDateRange : {StartDate} - {EndDate} \n Priority : {Priority}"; 
                
    //            }
    //} 
   
}