using Microsoft.IdentityModel.Tokens;
using MovieTheatreBooking.Models;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Text;
using System.Windows.Forms;

namespace MovieTheatreBooking
{
    public partial class SeatView : Form
    {
        int showId;
        List<int> seletedSeats = new List<int>();
        double TotalPrice = 0;
        AppDbContext context = new AppDbContext();
        public SeatView(int showId)
        {
            InitializeComponent();
            this.showId = showId;
        }

        private void SeatView_Load(object sender, EventArgs e)
        {
            panel2.BackColor = Color.Beige;
            panel3.BackColor = Color.Silver;
            panel4.BackColor = Color.Gold;
            var data = context.Shows.Where(u => u.ShowId == showId).Select(u => new
            {
                u.Theatre.TheatreName,
                u.TheatreId,
                u.Movie.MovieName

            }).FirstOrDefault();
            label2.Text = data.TheatreName;
            label3.Text = data.MovieName;
            var seats = context.Seats.Where(u => u.TheatreId == data.TheatreId)
            .Select(u => new
            {
                u.SeatId,
                u.SeatNumber,
                u.Category,
                u.Price,
                IsBooked = context.TicketSeats.Where(i => i.SeatId == u.SeatId).FirstOrDefault() == null
            }).OrderBy(u => u.SeatNumber).ToList();
            flowLayoutPanel1.FlowDirection = FlowDirection.BottomUp;
            flowLayoutPanel1.WrapContents = false;
         
            for (int i = 0; i < seats.Count / 10; i++)
            {
                var flow = new FlowLayoutPanel();
                flow.AutoSize = true;
                flow.AutoScroll = false;
                flow.FlowDirection = FlowDirection.LeftToRight;
                flow.WrapContents = false;

                for (int j = 0; j < 10; j++)
                {
                    if(i*10 + j> seats.Count) { break; }
                    var panel = new Panel();
                    var item = seats[i * 10 + j];
                    panel.Click += seatClick;
                    panel.Size = new Size((flowLayoutPanel1.Width - 120) / 10, 50);
                    panel.Margin = new Padding(5);
                    panel.Padding = new Padding(5);
                    panel.Name = item.Category.Trim();
                    panel.BackColor = item.Category.Trim() == "Prime Plus" ? Color.Gold : item.Category.Trim() == "Plus" ? Color.Silver : Color.Beige;
                    if (!item.IsBooked)
                    {
                        panel.BackColor = Color.Gray;
                        panel.Enabled = false;
                    }
                    panel.Tag = item.SeatId;
                    var lbl = new Label();
                    lbl.Text = item.SeatNumber.Trim();
                    panel.Controls.Add(lbl);

                    flow.Controls.Add(panel);
                }
                flowLayoutPanel1.Controls.Add(flow);
            }

        }
        private void seatClick(object sender, EventArgs e)
        {
           


            var panel = sender as Panel;
            var seatId = (int)panel.Tag;
            var name = panel.Name;
            var seat = context.Seats.Find(seatId);
            if (seletedSeats.Contains(seatId))
            {
                panel.BackColor = name == "Prime Plus" ? Color.Gold : name == "Plus" ? Color.Silver : Color.Beige;

                TotalPrice -= seat.Price;
                seletedSeats.Remove(seatId);
            }

            else
            {
                panel.BackColor = Color.Blue;
                seletedSeats.Add(seatId);
                TotalPrice += seat.Price;
            }
            label9.Text = $"Price of selected seat(s ) : {TotalPrice}";




        }
        private void label4_Click(object sender, EventArgs e)
        {
         
        }

        private void button1_Click(object sender, EventArgs e)
        {
            var name = textBox1.Text.Trim();
            if (name.IsNullOrEmpty())
            {
                MessageBox.Show("Please Enter Your Name.");
                return;
            }
            var dialogres = MessageBox.Show($"Do you want to Confirm Booking?", "Seat Booking ", MessageBoxButtons.OKCancel, MessageBoxIcon.Question);
            if (dialogres == DialogResult.OK)
            {
                List<TicketSeat> tk = new List<TicketSeat>();
                foreach (var item in seletedSeats)
                {
                    var s = new TicketSeat
                    {
                        SeatId = item
                    };
                    tk.Add(s);
                }
                var ticket = new Ticket
                {
                    Name = name,
                    ShowId = showId,
                    TicketSeats = tk

                };
                context.Tickets.Add(ticket);
                context.SaveChanges();
                DialogResult = DialogResult.OK;
            }
        }
    }
}
