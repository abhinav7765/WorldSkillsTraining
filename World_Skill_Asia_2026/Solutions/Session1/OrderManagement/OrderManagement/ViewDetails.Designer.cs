namespace OrderManagement
{
    partial class ViewDetails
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
            label4 = new Label();
            label5 = new Label();
            tid = new Label();
            TcName = new Label();
            TorderDate = new Label();
            Tamount = new Label();
            label10 = new Label();
            dataGridView1 = new DataGridView();
            comboStatus = new ComboBox();
            button1 = new Button();
            button2 = new Button();
            ((System.ComponentModel.ISupportInitialize)dataGridView1).BeginInit();
            SuspendLayout();
            // 
            // label1
            // 
            label1.AutoSize = true;
            label1.Location = new Point(76, 27);
            label1.Name = "label1";
            label1.Size = new Size(77, 20);
            label1.TabIndex = 0;
            label1.Text = "Order ID : ";
            // 
            // label2
            // 
            label2.AutoSize = true;
            label2.Location = new Point(22, 50);
            label2.Name = "label2";
            label2.Size = new Size(131, 20);
            label2.TabIndex = 1;
            label2.Text = "Customer Name  : ";
            // 
            // label3
            // 
            label3.AutoSize = true;
            label3.Location = new Point(59, 74);
            label3.Name = "label3";
            label3.Size = new Size(94, 20);
            label3.TabIndex = 2;
            label3.Text = "Order Date : ";
            // 
            // label4
            // 
            label4.AutoSize = true;
            label4.Location = new Point(43, 95);
            label4.Name = "label4";
            label4.Size = new Size(110, 20);
            label4.TabIndex = 3;
            label4.Text = "Total Amount : ";
            // 
            // label5
            // 
            label5.AutoSize = true;
            label5.Location = new Point(51, 132);
            label5.Name = "label5";
            label5.Size = new Size(102, 20);
            label5.TabIndex = 4;
            label5.Text = "Order Status : ";
            // 
            // tid
            // 
            tid.AutoSize = true;
            tid.Location = new Point(146, 28);
            tid.Name = "tid";
            tid.Size = new Size(50, 20);
            tid.TabIndex = 5;
            tid.Text = "label6";
            // 
            // TcName
            // 
            TcName.AutoSize = true;
            TcName.Location = new Point(146, 50);
            TcName.Name = "TcName";
            TcName.Size = new Size(50, 20);
            TcName.TabIndex = 6;
            TcName.Text = "label7";
            // 
            // TorderDate
            // 
            TorderDate.AutoSize = true;
            TorderDate.Location = new Point(146, 74);
            TorderDate.Name = "TorderDate";
            TorderDate.Size = new Size(50, 20);
            TorderDate.TabIndex = 7;
            TorderDate.Text = "label8";
            // 
            // Tamount
            // 
            Tamount.AutoSize = true;
            Tamount.Location = new Point(146, 96);
            Tamount.Name = "Tamount";
            Tamount.Size = new Size(50, 20);
            Tamount.TabIndex = 8;
            Tamount.Text = "label9";
            // 
            // label10
            // 
            label10.AutoSize = true;
            label10.Location = new Point(12, 182);
            label10.Name = "label10";
            label10.Size = new Size(100, 20);
            label10.TabIndex = 9;
            label10.Text = "List of items : ";
            // 
            // dataGridView1
            // 
            dataGridView1.AllowUserToAddRows = false;
            dataGridView1.AllowUserToDeleteRows = false;
            dataGridView1.AutoSizeColumnsMode = DataGridViewAutoSizeColumnsMode.Fill;
            dataGridView1.ColumnHeadersHeightSizeMode = DataGridViewColumnHeadersHeightSizeMode.AutoSize;
            dataGridView1.Location = new Point(12, 215);
            dataGridView1.Name = "dataGridView1";
            dataGridView1.ReadOnly = true;
            dataGridView1.RowHeadersWidth = 51;
            dataGridView1.Size = new Size(496, 178);
            dataGridView1.TabIndex = 11;
            // 
            // comboStatus
            // 
            comboStatus.FormattingEnabled = true;
            comboStatus.Items.AddRange(new object[] { "Processing", "Completed", "Cancelled" });
            comboStatus.Location = new Point(159, 129);
            comboStatus.Name = "comboStatus";
            comboStatus.Size = new Size(151, 28);
            comboStatus.TabIndex = 12;
            // 
            // button1
            // 
            button1.Location = new Point(97, 409);
            button1.Name = "button1";
            button1.Size = new Size(137, 29);
            button1.TabIndex = 13;
            button1.Text = "Save";
            button1.UseVisualStyleBackColor = true;
            button1.Click += button1_Click;
            // 
            // button2
            // 
            button2.Location = new Point(282, 409);
            button2.Name = "button2";
            button2.Size = new Size(132, 29);
            button2.TabIndex = 14;
            button2.Text = "Cancel";
            button2.UseVisualStyleBackColor = true;
            button2.Click += button2_Click;
            // 
            // ViewDetails
            // 
            AutoScaleDimensions = new SizeF(8F, 20F);
            AutoScaleMode = AutoScaleMode.Font;
            ClientSize = new Size(520, 450);
            Controls.Add(button2);
            Controls.Add(button1);
            Controls.Add(comboStatus);
            Controls.Add(dataGridView1);
            Controls.Add(label10);
            Controls.Add(Tamount);
            Controls.Add(TorderDate);
            Controls.Add(TcName);
            Controls.Add(tid);
            Controls.Add(label5);
            Controls.Add(label4);
            Controls.Add(label3);
            Controls.Add(label2);
            Controls.Add(label1);
            Name = "ViewDetails";
            Text = "ViewDetails";
            Load += ViewDetails_Load;
            ((System.ComponentModel.ISupportInitialize)dataGridView1).EndInit();
            ResumeLayout(false);
            PerformLayout();
        }

        #endregion

        private Label label1;
        private Label label2;
        private Label label3;
        private Label label4;
        private Label label5;
        private Label tid;
        private Label TcName;
        private Label TorderDate;
        private Label Tamount;
        private Label label10;
        private DataGridView dataGridView1;
        private ComboBox comboStatus;
        private Button button1;
        private Button button2;
    }
}