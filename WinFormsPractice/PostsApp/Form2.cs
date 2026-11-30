using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Text;
using System.Text.Json;
using System.Windows.Forms;

namespace PostsApp
{
    public partial class Form2 : Form
    {
        int userId;
        public Form2(int userId)
        {
            InitializeComponent();
            this.userId = userId;
        }

        private async void Form2_Load(object sender, EventArgs e)
        {
            var client = new HttpClient();
            var response = await client.GetAsync($"https://dummyjson.com/users/{userId}");
            if (!response.IsSuccessStatusCode)
            {
                MessageBox.Show(response.ReasonPhrase);
                return;
            }
            var json = await response.Content.ReadAsStringAsync();
            var user = JsonSerializer.Deserialize<User>(json);

            pictureBox1.LoadAsync(user.image);
            
            label1.Text = $"Name :{user.firstName} {user.maidenName} {user.lastName}";
            label2.Text = $"Gender : {user.gender}"; 
            label3.Text = $"Email : {user.email}";
            label4.Text = $"Phone : {user.phone}";
            label5.Text = $"Birthdate : {user.birthDate}";
        }
    }
}
