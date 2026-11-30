using LuckyDrawCampaign.Models;
using Microsoft.EntityFrameworkCore;
using Microsoft.IdentityModel.Tokens;
using System;
using System.Collections;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Text;
using System.Windows.Forms;

namespace LuckyDrawCampaign
{
    public partial class AddEditCampaign : Form
    {
        AppDbContext context = new AppDbContext();
        int? id;
        List<CarType> cars;
        public AddEditCampaign(int? id)
        {
            InitializeComponent();
            this.id = id;

        }

        private void AddEditCampaign_Load(object sender, EventArgs e)
        {
            cars = context.CarTypes.ToList();

            LoadCars();
            if (id != null)
            {
                var campaign = context.LuckyDrawCampaigns.Include(u => u.LuckyDrawPrizeCarTypes).Where(u => u.CampaignId == id).FirstOrDefault();
                textBox1.Text = campaign.CampaignName;
                numericUpDown1.Value = campaign.AmountPerDraw;
                dateTimePicker1.Value = campaign.StartDate.ToDateTime(TimeOnly.MinValue);
                dateTimePicker2.Value = campaign.EndDate.ToDateTime(TimeOnly.MinValue);
                checkBox1.Checked = campaign.IsActive;
                foreach (var item in campaign.LuckyDrawPrizeCarTypes)
                {
                    var index = cars.FindIndex(u => u.CarTypeId == item.CarTypeId);
                    (this.Controls.Find($"car{index}", true)[0] as CheckBox).Checked = true;
                    (this.Controls.Find($"numProb{index}", true)[0] as NumericUpDown).Value = item.WinningProbability * 100;
                    (this.Controls.Find($"numQty{index}", true)[0] as NumericUpDown).Value = (decimal)item.RemainingQuantity;

                }
            }

        }
        private void LoadCars()
        {
            CarFlowCotrol.Controls.Clear();


            for (int i = 0; i < cars.Count; i++)
            {
                var equipment = context.CarLimitedOptions
              .Where(u => u.CarTypeId == cars[i].CarTypeId)
              .Select(e => e.Equipment.Name)
                  .ToList();
                FlowLayoutPanel flow = new FlowLayoutPanel();

                //flow.Width = 300;
                flow.AutoSize = true;
                flow.AutoSizeMode = AutoSizeMode.GrowAndShrink;

                flow.FlowDirection = FlowDirection.TopDown;
                flow.WrapContents = false;

                flow.BackColor = Color.AliceBlue;
                flow.BorderStyle = BorderStyle.FixedSingle;

                flow.Padding = new Padding(10);
                flow.Margin = new Padding(5);

                CheckBox carname = new CheckBox();
                carname.Text = cars[i].Name;
                carname.AutoSize = true;
                carname.Name = $"car{i}";
                carname.Tag = cars[i].CarTypeId;
                carname.CheckedChanged += onCheckChange;
                Label lblInfo = new Label();
                lblInfo.AutoSize = true;

                lblInfo.Text =
                    $"{cars[i].Code}\n" +
                    $"{cars[i].Description}\n" +
                    $"Price : €{cars[i].Price}";

                flow.Controls.Add(carname);
                flow.Controls.Add(lblInfo);

                foreach (var e in equipment)
                {
                    Label lbl = new Label();

                    lbl.AutoSize = true;
                    lbl.Text = "• " + e;

                    flow.Controls.Add(lbl);
                }
                NumericUpDown numProb = new NumericUpDown();
                numProb.Name = $"numProb{i}";

                numProb.Minimum = 0;
                numProb.Maximum = 100;
                numProb.DecimalPlaces = 2;

                NumericUpDown numQty = new NumericUpDown();
                numQty.Name = $"numQty{i}";

                numQty.Minimum = 0;
                numQty.Maximum = 99999;

                Label lblProb = new Label();
                lblProb.Name = "lblProb";
                lblProb.Text = "Winning Probability (%)";

                Label lblQty = new Label();
                lblQty.Name = "lblQty";
                lblQty.Text = "Quantity Limit";

                // initially hidden
                lblProb.Visible = false;
                numProb.Visible = false;

                lblQty.Visible = false;
                numQty.Visible = false;



                flow.Controls.Add(lblProb);
                flow.Controls.Add(numProb);

                flow.Controls.Add(lblQty);
                flow.Controls.Add(numQty);
                CarFlowCotrol.Controls.Add(flow);
            }
        }

        public void onCheckChange(object sender, EventArgs e)
        {
            var cb = sender as CheckBox;

            FlowLayoutPanel flow = cb.Parent as FlowLayoutPanel;

            foreach (var item in flow.Controls)
            {
                if (item is NumericUpDown)
                {
                    (item as NumericUpDown).Visible = cb.Checked;
                }
            }
            flow.Controls["lblProb"].Visible = cb.Checked;

            flow.Controls["lblQty"].Visible = cb.Checked;
        }


        private void button1_Click(object sender, EventArgs e)
        {
            List<LuckyDrawPrizeCarType> carPrizeTypes = new List<LuckyDrawPrizeCarType>();
            for (int i = 0; i < cars.Count; i++)
            {
                var cb = this.Controls.Find($"car{i}", true)[0] as CheckBox;
                var prob = this.Controls.Find($"numProb{i}", true)[0] as NumericUpDown;
                var quant = this.Controls.Find($"numQty{i}", true)[0] as NumericUpDown;

                if (cb.Checked)
                {
                    var c = new LuckyDrawPrizeCarType
                    {
                        CarTypeId = (Guid)cb.Tag,
                        WinningProbability = Math.Round(prob.Value, 2) / 100,
                        RemainingQuantity = (int?)quant.Value ?? null
                    };
                    carPrizeTypes.Add(c);
                }
            }
            if (carPrizeTypes.Count < 1)
            {
                MessageBox.Show("Please select atleast a car ");
                return;
            }
            var name = textBox1.Text.Trim();
            if (name.IsNullOrEmpty())
            {
                MessageBox.Show("Name Can not be Empty");
                return;
            }
            if (numericUpDown1.Value < 1)
            {
                MessageBox.Show("Amount per Draw must be greater than 0");
                return;
            }
            var startDate = DateOnly.FromDateTime(dateTimePicker1.Value);
            var endDate = DateOnly.FromDateTime(dateTimePicker2.Value);
            if (!(endDate >= startDate))
            {
                MessageBox.Show("End Date must be greater than or equal to Start Date");
                return;
            }
            var overlap = context.LuckyDrawCampaigns.Where(u => u.StartDate >= endDate && u.EndDate <= startDate && id == null ? true : id == u.CampaignId).FirstOrDefault();
            if (overlap != null)
            {
                MessageBox.Show("Date Overlaps with another campaign please change the date.");
                return;
            }


            var campaign = new Models.LuckyDrawCampaign
            {
                CampaignId = id ?? null,
                CampaignName = name,
                AmountPerDraw = numericUpDown1.Value,
                StartDate = startDate,
                EndDate = endDate,
                IsActive = checkBox1.Checked,
                LuckyDrawPrizeCarTypes = carPrizeTypes
            };
            context.LuckyDrawCampaigns.Add(campaign);
            context.SaveChanges();
            DialogResult = DialogResult.OK;
        }

        private void button2_Click(object sender, EventArgs e)
        {
            DialogResult = DialogResult.Cancel;
        }
    }
}
