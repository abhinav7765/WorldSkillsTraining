namespace LuckyDrawCampaign
{
    partial class AddEditCampaign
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
            textBox1 = new TextBox();
            numericUpDown1 = new NumericUpDown();
            dateTimePicker1 = new DateTimePicker();
            dateTimePicker2 = new DateTimePicker();
            label4 = new Label();
            label5 = new Label();
            checkBox1 = new CheckBox();
            label6 = new Label();
            label7 = new Label();
            CarFlowCotrol = new FlowLayoutPanel();
            button1 = new Button();
            button2 = new Button();
            ((System.ComponentModel.ISupportInitialize)numericUpDown1).BeginInit();
            SuspendLayout();
            // 
            // label1
            // 
            label1.AutoSize = true;
            label1.Font = new Font("Segoe UI", 12F, FontStyle.Bold, GraphicsUnit.Point, 0);
            label1.Location = new Point(11, 6);
            label1.Name = "label1";
            label1.Size = new Size(150, 28);
            label1.TabIndex = 0;
            label1.Text = "Add Campaign";
            // 
            // label2
            // 
            label2.AutoSize = true;
            label2.Location = new Point(11, 66);
            label2.Name = "label2";
            label2.Size = new Size(132, 20);
            label2.TabIndex = 1;
            label2.Text = "Campaign Name : ";
            // 
            // label3
            // 
            label3.AutoSize = true;
            label3.Location = new Point(4, 96);
            label3.Name = "label3";
            label3.Size = new Size(140, 20);
            label3.TabIndex = 2;
            label3.Text = " Amount per draw : ";
            // 
            // textBox1
            // 
            textBox1.Location = new Point(150, 63);
            textBox1.Name = "textBox1";
            textBox1.Size = new Size(257, 27);
            textBox1.TabIndex = 3;
            // 
            // numericUpDown1
            // 
            numericUpDown1.Location = new Point(210, 96);
            numericUpDown1.Name = "numericUpDown1";
            numericUpDown1.Size = new Size(123, 27);
            numericUpDown1.TabIndex = 4;
            // 
            // dateTimePicker1
            // 
            dateTimePicker1.Format = DateTimePickerFormat.Short;
            dateTimePicker1.Location = new Point(150, 129);
            dateTimePicker1.Name = "dateTimePicker1";
            dateTimePicker1.Size = new Size(183, 27);
            dateTimePicker1.TabIndex = 5;
            // 
            // dateTimePicker2
            // 
            dateTimePicker2.Format = DateTimePickerFormat.Short;
            dateTimePicker2.Location = new Point(150, 162);
            dateTimePicker2.Name = "dateTimePicker2";
            dateTimePicker2.Size = new Size(183, 27);
            dateTimePicker2.TabIndex = 6;
            // 
            // label4
            // 
            label4.AutoSize = true;
            label4.Location = new Point(55, 129);
            label4.Name = "label4";
            label4.Size = new Size(87, 20);
            label4.TabIndex = 7;
            label4.Text = "Start Date : ";
            // 
            // label5
            // 
            label5.AutoSize = true;
            label5.Location = new Point(63, 169);
            label5.Name = "label5";
            label5.Size = new Size(81, 20);
            label5.TabIndex = 8;
            label5.Text = "End Date : ";
            // 
            // checkBox1
            // 
            checkBox1.AutoSize = true;
            checkBox1.Location = new Point(130, 210);
            checkBox1.Name = "checkBox1";
            checkBox1.Size = new Size(120, 24);
            checkBox1.TabIndex = 9;
            checkBox1.Text = "Active Status ";
            checkBox1.TextAlign = ContentAlignment.MiddleCenter;
            checkBox1.UseVisualStyleBackColor = true;
            // 
            // label6
            // 
            label6.AutoSize = true;
            label6.Location = new Point(150, 98);
            label6.Name = "label6";
            label6.Size = new Size(56, 20);
            label6.TabIndex = 11;
            label6.Text = "Every €";
            // 
            // label7
            // 
            label7.Location = new Point(339, 93);
            label7.Name = "label7";
            label7.Size = new Size(87, 45);
            label7.TabIndex = 12;
            label7.Text = "= 1 Draw Chance";
            // 
            // CarFlowCotrol
            // 
            CarFlowCotrol.AutoScroll = true;
            CarFlowCotrol.AutoSizeMode = AutoSizeMode.GrowAndShrink;
            CarFlowCotrol.BackColor = Color.FromArgb(255, 255, 192);
            CarFlowCotrol.FlowDirection = FlowDirection.TopDown;
            CarFlowCotrol.Location = new Point(413, 63);
            CarFlowCotrol.MaximumSize = new Size(0, 750);
            CarFlowCotrol.Name = "CarFlowCotrol";
            CarFlowCotrol.Size = new Size(375, 375);
            CarFlowCotrol.TabIndex = 13;
            CarFlowCotrol.WrapContents = false;
            // 
            // button1
            // 
            button1.Location = new Point(22, 373);
            button1.Name = "button1";
            button1.Size = new Size(148, 29);
            button1.TabIndex = 14;
            button1.Text = "Save Campaign";
            button1.UseVisualStyleBackColor = true;
            button1.Click += button1_Click;
            // 
            // button2
            // 
            button2.Location = new Point(230, 373);
            button2.Name = "button2";
            button2.Size = new Size(139, 29);
            button2.TabIndex = 15;
            button2.Text = "Cancel";
            button2.UseVisualStyleBackColor = true;
            button2.Click += button2_Click;
            // 
            // AddEditCampaign
            // 
            AutoScaleDimensions = new SizeF(8F, 20F);
            AutoScaleMode = AutoScaleMode.Font;
            ClientSize = new Size(800, 450);
            Controls.Add(button2);
            Controls.Add(button1);
            Controls.Add(CarFlowCotrol);
            Controls.Add(label7);
            Controls.Add(label6);
            Controls.Add(checkBox1);
            Controls.Add(label5);
            Controls.Add(label4);
            Controls.Add(dateTimePicker2);
            Controls.Add(dateTimePicker1);
            Controls.Add(numericUpDown1);
            Controls.Add(textBox1);
            Controls.Add(label3);
            Controls.Add(label2);
            Controls.Add(label1);
            Name = "AddEditCampaign";
            Text = "AddEditCampaign";
            Load += AddEditCampaign_Load;
            ((System.ComponentModel.ISupportInitialize)numericUpDown1).EndInit();
            ResumeLayout(false);
            PerformLayout();
        }

        #endregion

        private Label label1;
        private Label label2;
        private Label label3;
        private TextBox textBox1;
        private NumericUpDown numericUpDown1;
        private DateTimePicker dateTimePicker1;
        private DateTimePicker dateTimePicker2;
        private Label label4;
        private Label label5;
        private CheckBox checkBox1;
        private Label label6;
        private Label label7;
        private FlowLayoutPanel CarFlowCotrol;
        private Button button1;
        private Button button2;
    }
}