namespace Customer_Loyalty_Management
{
    partial class UserDetail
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
            labelasd1 = new Label();
            sdaa = new Label();
            label3sad = new Label();
            label4 = new Label();
            label5ds = new Label();
            label6dsc = new Label();
            numericUpDown1 = new NumericUpDown();
            label1 = new Label();
            label2 = new Label();
            label3 = new Label();
            label5 = new Label();
            button1 = new Button();
            button2 = new Button();
            button3 = new Button();
            panel1 = new Panel();
            label8 = new Label();
            button4 = new Button();
            label7 = new Label();
            dataGridView1 = new DataGridView();
            label6 = new Label();
            button5 = new Button();
            ((System.ComponentModel.ISupportInitialize)numericUpDown1).BeginInit();
            panel1.SuspendLayout();
            ((System.ComponentModel.ISupportInitialize)dataGridView1).BeginInit();
            SuspendLayout();
            // 
            // labelasd1
            // 
            labelasd1.AutoSize = true;
            labelasd1.Font = new Font("Segoe UI", 12F, FontStyle.Bold, GraphicsUnit.Point, 0);
            labelasd1.Location = new Point(25, 18);
            labelasd1.Name = "labelasd1";
            labelasd1.Size = new Size(174, 28);
            labelasd1.TabIndex = 0;
            labelasd1.Text = "Customer Details";
            // 
            // sdaa
            // 
            sdaa.AutoSize = true;
            sdaa.Location = new Point(74, 78);
            sdaa.Name = "sdaa";
            sdaa.Size = new Size(91, 20);
            sdaa.TabIndex = 1;
            sdaa.Text = "First Name : ";
            // 
            // label3sad
            // 
            label3sad.AutoSize = true;
            label3sad.Location = new Point(75, 111);
            label3sad.Name = "label3sad";
            label3sad.Size = new Size(90, 20);
            label3sad.TabIndex = 2;
            label3sad.Text = "Last Name : ";
            // 
            // label4
            // 
            label4.AutoSize = true;
            label4.Location = new Point(98, 144);
            label4.Name = "label4";
            label4.Size = new Size(57, 20);
            label4.TabIndex = 3;
            label4.Text = "Email : ";
            // 
            // label5ds
            // 
            label5ds.AutoSize = true;
            label5ds.Location = new Point(12, 179);
            label5ds.Name = "label5ds";
            label5ds.Size = new Size(153, 20);
            label5ds.TabIndex = 4;
            label5ds.Text = "Member Ship Status : ";
            // 
            // label6dsc
            // 
            label6dsc.AutoSize = true;
            label6dsc.Location = new Point(51, 217);
            label6dsc.Name = "label6dsc";
            label6dsc.Size = new Size(104, 20);
            label6dsc.TabIndex = 5;
            label6dsc.Text = "Loyalty Point : ";
            // 
            // numericUpDown1
            // 
            numericUpDown1.Location = new Point(171, 210);
            numericUpDown1.Name = "numericUpDown1";
            numericUpDown1.Size = new Size(150, 27);
            numericUpDown1.TabIndex = 6;
            numericUpDown1.ValueChanged += numericUpDown1_ValueChanged;
            // 
            // label1
            // 
            label1.AutoSize = true;
            label1.Location = new Point(171, 78);
            label1.Name = "label1";
            label1.Size = new Size(50, 20);
            label1.TabIndex = 7;
            label1.Text = "label1";
            // 
            // label2
            // 
            label2.AutoSize = true;
            label2.Location = new Point(171, 111);
            label2.Name = "label2";
            label2.Size = new Size(50, 20);
            label2.TabIndex = 8;
            label2.Text = "label2";
            // 
            // label3
            // 
            label3.AutoSize = true;
            label3.Location = new Point(171, 144);
            label3.Name = "label3";
            label3.Size = new Size(50, 20);
            label3.TabIndex = 9;
            label3.Text = "label3";
            // 
            // label5
            // 
            label5.AutoSize = true;
            label5.Location = new Point(171, 179);
            label5.Name = "label5";
            label5.Size = new Size(50, 20);
            label5.TabIndex = 10;
            label5.Text = "label5";
            // 
            // button1
            // 
            button1.Location = new Point(36, 287);
            button1.Name = "button1";
            button1.Size = new Size(91, 55);
            button1.TabIndex = 11;
            button1.Text = "Save Changes ";
            button1.UseVisualStyleBackColor = true;
            button1.Click += button1_Click;
            // 
            // button2
            // 
            button2.Location = new Point(152, 287);
            button2.Name = "button2";
            button2.Size = new Size(94, 55);
            button2.TabIndex = 12;
            button2.Text = "Cancel";
            button2.UseVisualStyleBackColor = true;
            button2.Click += button2_Click;
            // 
            // button3
            // 
            button3.Location = new Point(292, 287);
            button3.Name = "button3";
            button3.Size = new Size(94, 55);
            button3.TabIndex = 13;
            button3.Text = "Recalculate Points";
            button3.UseVisualStyleBackColor = true;
            button3.Click += button3_Click;
            // 
            // panel1
            // 
            panel1.Controls.Add(label8);
            panel1.Controls.Add(button4);
            panel1.Controls.Add(label7);
            panel1.Controls.Add(dataGridView1);
            panel1.Controls.Add(label6);
            panel1.Location = new Point(393, 18);
            panel1.Name = "panel1";
            panel1.Size = new Size(381, 328);
            panel1.TabIndex = 14;
            // 
            // label8
            // 
            label8.AutoSize = true;
            label8.Location = new Point(3, 269);
            label8.Name = "label8";
            label8.Size = new Size(301, 20);
            label8.TabIndex = 4;
            label8.Text = "Extra 25 Points : Today is Joining Anniversary";
            label8.Visible = false;
            // 
            // button4
            // 
            button4.Location = new Point(219, 295);
            button4.Name = "button4";
            button4.Size = new Size(159, 29);
            button4.TabIndex = 3;
            button4.Text = "Cunfirm Update";
            button4.UseVisualStyleBackColor = true;
            button4.Click += button4_Click;
            // 
            // label7
            // 
            label7.AutoSize = true;
            label7.Location = new Point(3, 304);
            label7.Name = "label7";
            label7.Size = new Size(120, 20);
            label7.TabIndex = 2;
            label7.Text = "Total Points : 100";
            // 
            // dataGridView1
            // 
            dataGridView1.AllowUserToAddRows = false;
            dataGridView1.AllowUserToDeleteRows = false;
            dataGridView1.ColumnHeadersHeightSizeMode = DataGridViewColumnHeadersHeightSizeMode.AutoSize;
            dataGridView1.Location = new Point(0, 40);
            dataGridView1.Name = "dataGridView1";
            dataGridView1.ReadOnly = true;
            dataGridView1.RowHeadersWidth = 51;
            dataGridView1.Size = new Size(378, 220);
            dataGridView1.TabIndex = 1;
            // 
            // label6
            // 
            label6.AutoSize = true;
            label6.Font = new Font("Segoe UI", 12F, FontStyle.Bold, GraphicsUnit.Point, 0);
            label6.Location = new Point(3, 9);
            label6.Name = "label6";
            label6.Size = new Size(182, 28);
            label6.TabIndex = 0;
            label6.Text = "Points Breakdown";
            // 
            // button5
            // 
            button5.Location = new Point(36, 252);
            button5.Name = "button5";
            button5.Size = new Size(172, 29);
            button5.TabIndex = 15;
            button5.Text = "Reedom Rewards ";
            button5.UseVisualStyleBackColor = true;
            button5.Click += button5_Click;
            // 
            // UserDetail
            // 
            AutoScaleDimensions = new SizeF(8F, 20F);
            AutoScaleMode = AutoScaleMode.Font;
            ClientSize = new Size(800, 369);
            Controls.Add(button5);
            Controls.Add(panel1);
            Controls.Add(button3);
            Controls.Add(button2);
            Controls.Add(button1);
            Controls.Add(label5);
            Controls.Add(label3);
            Controls.Add(label2);
            Controls.Add(label1);
            Controls.Add(numericUpDown1);
            Controls.Add(label6dsc);
            Controls.Add(label5ds);
            Controls.Add(label4);
            Controls.Add(label3sad);
            Controls.Add(sdaa);
            Controls.Add(labelasd1);
            Name = "UserDetail";
            Text = "UserDetail";
            Load += UserDetail_Load;
            ((System.ComponentModel.ISupportInitialize)numericUpDown1).EndInit();
            panel1.ResumeLayout(false);
            panel1.PerformLayout();
            ((System.ComponentModel.ISupportInitialize)dataGridView1).EndInit();
            ResumeLayout(false);
            PerformLayout();
        }

        #endregion

        private Label labelasd1;
        private Label sdaa;
        private Label label3sad;
        private Label label4;
        private Label label5ds;
        private Label label6dsc;
        private NumericUpDown numericUpDown1;
        private Label label1;
        private Label label2;
        private Label label3;
        private Label label5;
        private Button button1;
        private Button button2;
        private Button button3;
        private Panel panel1;
        private Button button4;
        private Label label7;
        private DataGridView dataGridView1;
        private Label label6;
        private Label label8;
        private Button button5;
    }
}