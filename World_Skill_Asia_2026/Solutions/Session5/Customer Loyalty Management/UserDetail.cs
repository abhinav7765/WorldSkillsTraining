using Customer_Loyalty_Management.Models;
using Microsoft.EntityFrameworkCore;
using Microsoft.VisualBasic.ApplicationServices;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Text;
using System.Windows.Forms;

namespace Customer_Loyalty_Management
{
    public partial class UserDetail : Form
    {
        Guid id;
        Account user;
        AppDbContext context = new AppDbContext();
        public UserDetail(Guid id)
        {
            InitializeComponent();
            this.id = id;
        }

        private void UserDetail_Load(object sender, EventArgs e)
        {

            panel1.Visible = false;
            numericUpDown1.Maximum = int.MaxValue;
            numericUpDown1.DecimalPlaces = 0;
            user = context.Accounts.Include(u => u.LoyaltyProgram).Include(u => u.Orders).Where(u => u.AccountId == id).FirstOrDefault();
            if (user == null) return;
            label1.Text = user.FirstName;
            label2.Text = user.LastName;
            label3.Text = user.Email;
            label5.Text = Form1.MembershipStatusText(user.MembershipStatus);
            numericUpDown1.Value = user.LoyaltyProgram.Points;
            button5.Visible = user.LoyaltyProgram.Points >= 1000 ? true : false;

        }

        private void button2_Click(object sender, EventArgs e)
        {
            this.Close();
        }

        private void button1_Click(object sender, EventArgs e)
        {
            context.SaveChanges();
            DialogResult = DialogResult.OK;
            this.Close();
        }

        private void numericUpDown1_ValueChanged(object sender, EventArgs e)
        {
            user.LoyaltyProgram.Points = (int)numericUpDown1.Value;
        }

        private void button3_Click(object sender, EventArgs e)
        {
            panel1.Visible = true;
            int basePoints = user.MembershipStatus switch
            {
                1 => 10,
                2 => 12,
                3 => 15,
                _ => 0
            };

            var dt = new DataTable();
            dt.Columns.Add("OrderDate", typeof(string));
            dt.Columns.Add("AmountSpent", typeof(string));
            dt.Columns.Add("PointsEarned", typeof(int));
            dt.Columns.Add("BonusPoints", typeof(int));
            foreach (var item in user.Orders)
            {
                var p = context.Promotions.Where(u => u.StartDate <= DateOnly.FromDateTime(item.OrderDateTime.DateTime)
                &&
                u.EndDate >= DateOnly.FromDateTime(item.OrderDateTime.DateTime)).FirstOrDefault();
                dt.Rows.Add(DateOnly.FromDateTime(item.OrderDateTime.DateTime),
                    item.TotalAmount,
                    Math.Floor(item.TotalAmount / 10) * basePoints,
                    p == null ? 0 : 5
                    );
            }

            var totalPoints = dt.AsEnumerable().Sum(u => u.Field<int>("PointsEarned") + u.Field<int>("BonusPoints"));
            if (user.JoinDateTime.Month == DateTime.Now.Month && user.JoinDateTime.Day == DateTime.Now.Day)
            {
                label8.Visible = true;
                totalPoints += 25;
            }
            dataGridView1.DataSource = dt;
            label7.Text = $"Total Points : {totalPoints}";
            user.LoyaltyProgram.Points = totalPoints;
        }

        private void button4_Click(object sender, EventArgs e)
        {
            context.SaveChanges();
            UserDetail_Load(null, null);
        }

        private void button5_Click(object sender, EventArgs e)
        {
            var form = new ReedemRewards(user.MembershipStatus);
            if(form.ShowDialog() == DialogResult.OK)
            {
                DialogResult = DialogResult.OK;
                user.LoyaltyProgram.Points -= 1000;
               switch (form.ChosenOption)
                {
                    case 1:
                        {
                            var promo = new Promotion
                            {
                                PromotionName = "5 euros discount on next purchase",
                                DiscountType = "FixedAmount",
                                DiscountValue = 5,
                                MinimumOrderValue = 0,
                                StartDate = DateOnly.FromDateTime(DateTime.Now),
                                EndDate = DateOnly.FromDateTime(DateTime.Now).AddDays(30),
                                Priority = 99,
                                ApplicableProducts="All"


                            };
                            context.Promotions.Add(promo);
                            context.SaveChanges();
                            MessageBox.Show("Reward Reedemed : \n 5 euros discount on next purchase");
                            break;
                        }
                    case 2:
                        {
                            var promo = new Promotion
                            {
                                PromotionName = "10 Percent discount on next purchase",
                                DiscountType = "Percentage",
                                DiscountValue = 10,
                                MinimumOrderValue = 0,
                                StartDate = DateOnly.FromDateTime(DateTime.Now),
                                EndDate = DateOnly.FromDateTime(DateTime.Now).AddDays(30),
                                Priority = 99,
                                ApplicableProducts = "All"


                            }; 
                            context.Promotions.Add(promo);
                            context.SaveChanges();
                            MessageBox.Show("Reward Reedemed : \n 10 Percent discount on next purchase");

                            break;
                        }
                    case 3:
                        {
                            user.MembershipStatus++;
                            context.SaveChanges();
                            MessageBox.Show($"Reward Reedemed : Memebership Updated to {Form1.MembershipStatusText(user.MembershipStatus)}");
                            break;
                        }
                      
                }
                UserDetail_Load(null, null);
            
            }
        }
    }
}
