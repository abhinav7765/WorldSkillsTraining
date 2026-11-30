using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Text;
using System.Windows.Forms;

namespace Customer_Loyalty_Management
{
    public partial class ReedemRewards : Form
    {
    public    int ChosenOption = -1;
        int memberStatus;
        public ReedemRewards(int memberStatus)
        {

            InitializeComponent();
            this.memberStatus = memberStatus;
        }

        private void ReedemRewards_Load(object sender, EventArgs e)
        {
              button3.Visible = memberStatus < 3;
        }

        private void button1_Click(object sender, EventArgs e)
        {
            ChosenOption = 1;
            DialogResult = DialogResult.OK;
            this.Close();
        }

        private void button2_Click(object sender, EventArgs e)
        {
            ChosenOption = 2;
            DialogResult = DialogResult.OK;
            this.Close();
        }

        private void button3_Click(object sender, EventArgs e)
        {
            ChosenOption = 3;
            DialogResult = DialogResult.OK;
            this.Close();
        }

        private void button4_Click(object sender, EventArgs e)
        {
            DialogResult = DialogResult.Cancel;
            this.Close();
        }
    }
}
