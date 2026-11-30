namespace MovieTheatreBooking
{
    partial class SeatView
    {
        /// <summary>
        /// Required designer variable.
        /// </summary>
        private System.ComponentModel.IContainer components = null;

        /// <summary>
        /// Clean up any resources being used.
        /// </summary>
        /// <param name="disposing">true if managed resources should be disposed; otherwise, false.</param>
        protected override void Dispose(bool disposing)
        {
            if (disposing && (components != null))
            {
                components.Dispose();
            }
            base.Dispose(disposing);
        }

        #region Windows Form Designer generated code

        /// <summary>
        /// Required method for Designer support - do not modify
        /// the contents of this method with the code editor.
        /// </summary>
        private void InitializeComponent()
        {
            label1 = new Label();
            label2 = new Label();
            label3 = new Label();
            flowLayoutPanel1 = new FlowLayoutPanel();
            panel1 = new Panel();
            label4 = new Label();
            label5 = new Label();
            textBox1 = new TextBox();
            panel2 = new Panel();
            label6 = new Label();
            label7 = new Label();
            panel3 = new Panel();
            label8 = new Label();
            panel4 = new Panel();
            label9 = new Label();
            button1 = new Button();
            panel1.SuspendLayout();
            panel2.SuspendLayout();
            panel3.SuspendLayout();
            panel4.SuspendLayout();
            SuspendLayout();
            // 
            // label1
            // 
            label1.AutoSize = true;
            label1.Location = new Point(12, 9);
            label1.Name = "label1";
            label1.Size = new Size(124, 20);
            label1.TabIndex = 0;
            label1.Text = "Seating View of : ";
            // 
            // label2
            // 
            label2.AutoSize = true;
            label2.Font = new Font("Segoe UI", 12F, FontStyle.Bold, GraphicsUnit.Point, 0);
            label2.Location = new Point(12, 40);
            label2.Name = "label2";
            label2.Size = new Size(70, 28);
            label2.TabIndex = 1;
            label2.Text = "label2";
            // 
            // label3
            // 
            label3.AutoSize = true;
            label3.Location = new Point(12, 68);
            label3.Name = "label3";
            label3.Size = new Size(50, 20);
            label3.TabIndex = 3;
            label3.Text = "label3";
            // 
            // flowLayoutPanel1
            // 
            flowLayoutPanel1.AutoScroll = true;
            flowLayoutPanel1.FlowDirection = FlowDirection.BottomUp;
            flowLayoutPanel1.Location = new Point(12, 108);
            flowLayoutPanel1.Name = "flowLayoutPanel1";
            flowLayoutPanel1.Size = new Size(776, 296);
            flowLayoutPanel1.TabIndex = 4;
            // 
            // panel1
            // 
            panel1.BackColor = Color.FromArgb(255, 224, 192);
            panel1.Controls.Add(label4);
            panel1.Location = new Point(182, 421);
            panel1.Name = "panel1";
            panel1.Size = new Size(427, 26);
            panel1.TabIndex = 0;
            // 
            // label4
            // 
            label4.AutoSize = true;
            label4.Font = new Font("Segoe UI", 9F, FontStyle.Bold, GraphicsUnit.Point, 0);
            label4.Location = new Point(170, 3);
            label4.Name = "label4";
            label4.Size = new Size(55, 20);
            label4.TabIndex = 0;
            label4.Text = "Screen";
            label4.Click += label4_Click;
            // 
            // label5
            // 
            label5.AutoSize = true;
            label5.Location = new Point(372, 9);
            label5.Name = "label5";
            label5.Size = new Size(60, 20);
            label5.TabIndex = 5;
            label5.Text = "Name : ";
            // 
            // textBox1
            // 
            textBox1.Location = new Point(427, 6);
            textBox1.Name = "textBox1";
            textBox1.Size = new Size(318, 27);
            textBox1.TabIndex = 6;
            // 
            // panel2
            // 
            panel2.Controls.Add(label6);
            panel2.Location = new Point(156, 68);
            panel2.Name = "panel2";
            panel2.Size = new Size(143, 27);
            panel2.TabIndex = 7;
            // 
            // label6
            // 
            label6.AutoSize = true;
            label6.Location = new Point(46, 2);
            label6.Name = "label6";
            label6.Size = new Size(60, 20);
            label6.TabIndex = 0;
            label6.Text = "General";
            // 
            // label7
            // 
            label7.AutoSize = true;
            label7.Location = new Point(46, 2);
            label7.Name = "label7";
            label7.Size = new Size(35, 20);
            label7.TabIndex = 0;
            label7.Text = "Plus";
            label7.TextAlign = ContentAlignment.TopCenter;
            // 
            // panel3
            // 
            panel3.Controls.Add(label7);
            panel3.Location = new Point(314, 68);
            panel3.Name = "panel3";
            panel3.Size = new Size(143, 27);
            panel3.TabIndex = 8;
            // 
            // label8
            // 
            label8.AutoSize = true;
            label8.Location = new Point(37, 3);
            label8.Name = "label8";
            label8.Size = new Size(77, 20);
            label8.TabIndex = 0;
            label8.Text = "Prime Plus";
            // 
            // panel4
            // 
            panel4.Controls.Add(label8);
            panel4.Location = new Point(466, 68);
            panel4.Name = "panel4";
            panel4.Size = new Size(143, 27);
            panel4.TabIndex = 8;
            // 
            // label9
            // 
            label9.AutoSize = true;
            label9.Location = new Point(418, 40);
            label9.Name = "label9";
            label9.Size = new Size(188, 20);
            label9.TabIndex = 9;
            label9.Text = "Price of selected seat(s ) : 0";
            // 
            // button1
            // 
            button1.Location = new Point(628, 64);
            button1.Name = "button1";
            button1.Size = new Size(140, 29);
            button1.TabIndex = 10;
            button1.Text = "Book TIckets";
            button1.UseVisualStyleBackColor = true;
            button1.Click += button1_Click;
            // 
            // SeatView
            // 
            AutoScaleDimensions = new SizeF(8F, 20F);
            AutoScaleMode = AutoScaleMode.Font;
            ClientSize = new Size(800, 450);
            Controls.Add(button1);
            Controls.Add(label9);
            Controls.Add(panel3);
            Controls.Add(panel4);
            Controls.Add(panel2);
            Controls.Add(textBox1);
            Controls.Add(label5);
            Controls.Add(panel1);
            Controls.Add(flowLayoutPanel1);
            Controls.Add(label3);
            Controls.Add(label2);
            Controls.Add(label1);
            Name = "SeatView";
            Text = "SeatView";
            Load += SeatView_Load;
            panel1.ResumeLayout(false);
            panel1.PerformLayout();
            panel2.ResumeLayout(false);
            panel2.PerformLayout();
            panel3.ResumeLayout(false);
            panel3.PerformLayout();
            panel4.ResumeLayout(false);
            panel4.PerformLayout();
            ResumeLayout(false);
            PerformLayout();
        }

        #endregion

        private Label label1;
        private Label label2;
        private Label label3;
        private FlowLayoutPanel flowLayoutPanel1;
        private Panel panel1;
        private Label label4;
        private Label label5;
        private TextBox textBox1;
        private Panel panel2;
        private Panel panel3;
        private Label label7;
        private Label label6;
        private Label label8;
        private Panel panel4;
        private Label label9;
        private Button button1;
    }
}