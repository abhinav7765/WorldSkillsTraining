using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Text;
using System.Windows.Forms;

namespace PostsApp
{
    public partial class BarGraph : Form
    {
        public BarGraph()
        {
            InitializeComponent();
        }

        private void BarGraph_Load(object sender, EventArgs e)
        {
            var list = new Dictionary<int, Color>()
            {
                { 23, Color.BlueViolet },
                { 43, Color.Red },
                { 56, Color.Gray },
                { 22, Color.Green },
                { 37, Color.Yellow },
                { 440, Color.BlueViolet },
                { 24, Color.Red },
                { 58, Color.Gray },
                { 26, Color.Green },
                { 39, Color.Yellow },
            };

            tableLayoutPanel1.ColumnStyles.Clear();
            tableLayoutPanel1.ColumnCount = list.Count();
            for(int  i=0; i < list.Count; i++)
            {
                tableLayoutPanel1.ColumnStyles.Add(
              new ColumnStyle(SizeType.Percent, 50));
            }
            var sum = list.Keys.Sum();
            foreach (var item in list)
            {

                var scrollpanel = new Panel();
                scrollpanel.BackColor = item.Value;
                scrollpanel.Padding = new Padding(0);
                scrollpanel.Margin = new Padding(0);
                scrollpanel.Width = (int)(
               flowLayoutPanel1.Width *
                       ((float)item.Key / sum)           );
                flowLayoutPanel1.FlowDirection = FlowDirection.LeftToRight;
                flowLayoutPanel1.Controls.Add(scrollpanel);
                var panel = new FlowLayoutPanel();
                panel.Dock = DockStyle.Fill;
                panel.AutoSize = true;
                panel.FlowDirection = FlowDirection.BottomUp;
                var bar = new Panel();
                bar.Height = item.Key * 4;
                bar.BackColor =    item.Value;
                panel.Controls.Add(bar);
                tableLayoutPanel1.Controls.Add(panel);
                
            }
        }
    }
}
