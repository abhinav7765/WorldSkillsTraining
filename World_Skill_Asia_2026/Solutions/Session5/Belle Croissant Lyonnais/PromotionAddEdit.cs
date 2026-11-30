using Belle_Croissant_Lyonnais.Models;
using Microsoft.EntityFrameworkCore;
using Microsoft.IdentityModel.Tokens;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Text;
using System.Windows.Forms;

namespace Belle_Croissant_Lyonnais
{
    public partial class PromotionAddEdit : Form
    {
        int? id = null;
        AppDbContext context = new AppDbContext();
        public PromotionAddEdit(int? id)
        {
            InitializeComponent();
            this.id = id;

        }

        private void PromotionAddEdit_Load(object sender, EventArgs e)
        {
            label9.Text = "Add New Promotion";
            numericUpDown1.Maximum = int.MaxValue;
            numericUpDown2.Maximum = int.MaxValue;
            numericUpDown3.Maximum = int.MaxValue;
            dateTimePicker1.Format = DateTimePickerFormat.Short;
            dateTimePicker2.Format = DateTimePickerFormat.Short;
            var product = context.Products.Select(u => u.ProductName).ToList();
            checkedListBox1.DataSource = product;
            comboBox1.SelectedIndex = 0;
            if (id != null)
            {
                label9.Text = "Edit Promotion";
                var promotion = context.Promotions.AsNoTracking().Where(u => u.PromotionId == id).FirstOrDefault();
                if (promotion == null) { MessageBox.Show("Promotion not found"); return; }
                textBox1.Text = promotion.PromotionName;
                numericUpDown1.Value = promotion.DiscountValue;
                comboBox1.SelectedItem = promotion.DiscountType;
                numericUpDown2.Value = promotion.MinimumOrderValue ?? 0;
                numericUpDown3.Value = promotion.Priority;
                dateTimePicker1.Value = promotion.StartDate.ToDateTime(TimeOnly.MinValue);
                dateTimePicker2.Value = promotion.EndDate.ToDateTime(TimeOnly.MinValue);
                var p = promotion.ApplicableProducts.Split(",");
                foreach (var item in p)
                {
                    var index = product.IndexOf(item); if (index == -1) continue;
                    checkedListBox1.SetItemChecked(index, true);
                }
            }
        }

        private void button1_Click(object sender, EventArgs e)
        {
            var applicableProduct = checkedListBox1.CheckedItems.Cast<string>();
            if(applicableProduct.Count() < 1) { MessageBox.Show("Please Select at least one product"); return; }
            var name = textBox1.Text.Trim();
            if (name.IsNullOrEmpty()) { MessageBox.Show("Please enter name of promotion"); return; }
            var disctype = comboBox1.SelectedItem.ToString();
            if(!(disctype == "FixedAmount" || disctype == "Percentage")) { MessageBox.Show("Please select Discount type."); return; }
            var startDate = DateOnly.FromDateTime(dateTimePicker1.Value);
            var enddate = DateOnly.FromDateTime(dateTimePicker2.Value);
            if(startDate > enddate) { MessageBox.Show("Start date should not be after end date");  return;  }
            var promtion = new Promotion
            {
                PromotionId = id ?? null,
                PromotionName = name,
                ApplicableProducts = string.Join("," , applicableProduct),
                  DiscountType = disctype,
                  DiscountValue = numericUpDown1.Value,
                  StartDate = startDate,
                  EndDate = enddate ,
                  MinimumOrderValue = numericUpDown2.Value,
                Priority = (int)numericUpDown3.Value
            };
            if(ConflictResolutionWizard.FindConflict(promtion).Count > 0)
            {
                MessageBox.Show("Conflict Found ");
                var form = new ConflictResolutionWizard(promtion);
                if(form.ShowDialog() == DialogResult.OK)
                {
                    promtion = form.promo;
                    
                    MessageBox.Show("Conflict Resolved");
                }else                return;
            }
            if(id != null)
            {
                context.Promotions.Update(promtion);
            }
            else
            {
                context.Promotions.Add(promtion);
            }
            context.SaveChanges();
            DialogResult = DialogResult.OK;
            this.Close();
        }

        private void button2_Click(object sender, EventArgs e)
        {
            DialogResult = DialogResult.Cancel;
            this.Close();
        }
    }
}
