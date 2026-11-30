using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Text;
using System.Text.Json;
using System.Windows.Forms;

namespace OrderManagement
{
    public partial class ViewDetails : Form
    {
        Guid Id;
        public ViewDetails(Guid id)
        {
            InitializeComponent();
            Id = id;
        }

        private async void ViewDetails_Load(object sender, EventArgs e)
        {
            var response = await Form1.client.GetAsync($"/api/Orders/{Id}");
            if (response.IsSuccessStatusCode != true) { MessageBox.Show("Server is Offline"); return; }
            var json = await response.Content.ReadAsStringAsync();
             var order = JsonSerializer.Deserialize<Order>(json, new JsonSerializerOptions { PropertyNameCaseInsensitive = true });

            tid.Text = order.id.ToString();
            TcName.Text = order.name;
            TorderDate.Text = order.date.ToString();
            Tamount.Text = order.tAmount.ToString();
            comboStatus.SelectedItem = Form1.OrderStatus[order.status];
            dataGridView1.DataSource = order.orderItem;
        }

        private void button2_Click(object sender, EventArgs e)
        {
            DialogResult = DialogResult.Cancel;
            this.Close();
        }

        private async void button1_Click(object sender, EventArgs e)
        {
            var selectedStatus = comboStatus.SelectedItem;
            if (selectedStatus == "Completed")
            {
                var response = await Form1.client.PutAsync($"/api/Orders/{Id}/complete", null);
                if (response.IsSuccessStatusCode != true) { MessageBox.Show(await response.Content.ReadAsStringAsync()); return; }
                else
                {
                    MessageBox.Show("Status Changed Successfully");
                    DialogResult = DialogResult.OK;
                    this.Close();
                }

            }
            else if (selectedStatus == "Cancelled")
            {
                var response = await Form1.client.PutAsync($"/api/Orders/{Id}/cancel", null);
                if (response.IsSuccessStatusCode != true) { MessageBox.Show(await response.Content.ReadAsStringAsync()); return; }
                else
                {
                    MessageBox.Show("Status Changed Successfully");
                    DialogResult = DialogResult.OK;
                    this.Close();
                }

            }
            else if (selectedStatus == "Processing")
            {
                MessageBox.Show("Changing Status to processing is not allowed"); return;
            }

        }
    }
}
