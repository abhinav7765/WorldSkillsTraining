namespace ProductManagement
{
    partial class AddEdit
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
            iDescription = new TextBox();
            label1 = new Label();
            label2 = new Label();
            label3 = new Label();
            label4 = new Label();
            label5 = new Label();
            iCat = new ComboBox();
            iPname = new TextBox();
            iPrice = new NumericUpDown();
            iCost = new NumericUpDown();
            iDate = new DateTimePicker();
            iActive = new CheckBox();
            btnsave = new Button();
            iSeasonal = new CheckBox();
            label6 = new Label();
            btnCancel = new Button();
            ((System.ComponentModel.ISupportInitialize)iPrice).BeginInit();
            ((System.ComponentModel.ISupportInitialize)iCost).BeginInit();
            SuspendLayout();
            // 
            // iDescription
            // 
            iDescription.Location = new Point(166, 320);
            iDescription.Multiline = true;
            iDescription.Name = "iDescription";
            iDescription.Size = new Size(301, 139);
            iDescription.TabIndex = 14;
            // 
            // label1
            // 
            label1.AutoSize = true;
            label1.Location = new Point(95, 27);
            label1.Name = "label1";
            label1.Size = new Size(80, 20);
            label1.TabIndex = 0;
            label1.Text = "Category : ";
            // 
            // label2
            // 
            label2.AutoSize = true;
            label2.Location = new Point(60, 82);
            label2.Name = "label2";
            label2.Size = new Size(115, 20);
            label2.TabIndex = 1;
            label2.Text = "Product Name : ";
            // 
            // label3
            // 
            label3.AutoSize = true;
            label3.Location = new Point(127, 132);
            label3.Name = "label3";
            label3.Size = new Size(48, 20);
            label3.TabIndex = 2;
            label3.Text = "Price :";
            // 
            // label4
            // 
            label4.AutoSize = true;
            label4.Location = new Point(126, 174);
            label4.Name = "label4";
            label4.Size = new Size(49, 20);
            label4.TabIndex = 3;
            label4.Text = "Cost : ";
            // 
            // label5
            // 
            label5.AutoSize = true;
            label5.Location = new Point(60, 222);
            label5.Name = "label5";
            label5.Size = new Size(132, 20);
            label5.TabIndex = 4;
            label5.Text = "Introduced Date  : ";
            // 
            // iCat
            // 
            iCat.FormattingEnabled = true;
            iCat.Items.AddRange(new object[] { "Bread", "Pastry", "Tarte", "Viennoiserie" });
            iCat.Location = new Point(217, 24);
            iCat.Name = "iCat";
            iCat.Size = new Size(228, 28);
            iCat.TabIndex = 5;
            // 
            // iPname
            // 
            iPname.Location = new Point(217, 75);
            iPname.Name = "iPname";
            iPname.Size = new Size(228, 27);
            iPname.TabIndex = 6;
            // 
            // iPrice
            // 
            iPrice.DecimalPlaces = 3;
            iPrice.Location = new Point(217, 125);
            iPrice.Maximum = new decimal(new int[] { 99999999, 0, 0, 0 });
            iPrice.Name = "iPrice";
            iPrice.Size = new Size(228, 27);
            iPrice.TabIndex = 7;
            // 
            // iCost
            // 
            iCost.DecimalPlaces = 3;
            iCost.Location = new Point(217, 172);
            iCost.Maximum = new decimal(new int[] { 9999999, 0, 0, 0 });
            iCost.Name = "iCost";
            iCost.Size = new Size(228, 27);
            iCost.TabIndex = 8;
            // 
            // iDate
            // 
            iDate.Format = DateTimePickerFormat.Short;
            iDate.Location = new Point(217, 222);
            iDate.Name = "iDate";
            iDate.Size = new Size(228, 27);
            iDate.TabIndex = 9;
            // 
            // iActive
            // 
            iActive.AutoSize = true;
            iActive.Location = new Point(126, 274);
            iActive.Name = "iActive";
            iActive.Size = new Size(72, 24);
            iActive.TabIndex = 10;
            iActive.Text = "Active";
            iActive.UseVisualStyleBackColor = true;
            // 
            // btnsave
            // 
            btnsave.Location = new Point(104, 484);
            btnsave.Name = "btnsave";
            btnsave.Size = new Size(94, 29);
            btnsave.TabIndex = 11;
            btnsave.Text = "Save";
            btnsave.UseVisualStyleBackColor = true;
            btnsave.Click += btnsave_Click;
            // 
            // iSeasonal
            // 
            iSeasonal.AutoSize = true;
            iSeasonal.Location = new Point(298, 274);
            iSeasonal.Name = "iSeasonal";
            iSeasonal.Size = new Size(90, 24);
            iSeasonal.TabIndex = 12;
            iSeasonal.Text = "Seasonal";
            iSeasonal.UseVisualStyleBackColor = true;
            // 
            // label6
            // 
            label6.AutoSize = true;
            label6.Location = new Point(64, 320);
            label6.Name = "label6";
            label6.Size = new Size(96, 20);
            label6.TabIndex = 13;
            label6.Text = "Description : ";
            // 
            // btnCancel
            // 
            btnCancel.Location = new Point(309, 484);
            btnCancel.Name = "btnCancel";
            btnCancel.Size = new Size(94, 29);
            btnCancel.TabIndex = 15;
            btnCancel.Text = "Cancel";
            btnCancel.UseVisualStyleBackColor = true;
            btnCancel.Click += btnCancel_Click;
            // 
            // AddEdit
            // 
            AutoScaleDimensions = new SizeF(8F, 20F);
            AutoScaleMode = AutoScaleMode.Font;
            ClientSize = new Size(500, 525);
            Controls.Add(btnCancel);
            Controls.Add(iDescription);
            Controls.Add(label6);
            Controls.Add(iSeasonal);
            Controls.Add(btnsave);
            Controls.Add(iActive);
            Controls.Add(iDate);
            Controls.Add(iCost);
            Controls.Add(iPrice);
            Controls.Add(iPname);
            Controls.Add(iCat);
            Controls.Add(label5);
            Controls.Add(label4);
            Controls.Add(label3);
            Controls.Add(label2);
            Controls.Add(label1);
            Name = "AddEdit";
            Text = "AddEdit";
            Load += AddEdit_Load;
            ((System.ComponentModel.ISupportInitialize)iPrice).EndInit();
            ((System.ComponentModel.ISupportInitialize)iCost).EndInit();
            ResumeLayout(false);
            PerformLayout();
        }

        #endregion

        private Label label1;
        private Label label2;
        private Label label3;
        private Label label4;
        private Label label5;
        private ComboBox iCat;
        private TextBox iPname;
        private NumericUpDown iPrice;
        private NumericUpDown iCost;
        private DateTimePicker iDate;
        private CheckBox iActive;
        private Button btnsave;
        private CheckBox iSeasonal;
        private Label label6;
        private TextBox iDescription;
        private Button btnCancel;
    }
}