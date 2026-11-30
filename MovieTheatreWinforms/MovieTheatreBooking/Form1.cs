using MovieTheatreBooking.Models;

namespace MovieTheatreBooking
{
    public partial class Form1 : Form
    {
        Models.AppDbContext context = new AppDbContext();
        public Form1()
        {
            InitializeComponent();
        }

        private void Form1_Load(object sender, EventArgs e)
        {

            var data = context.Shows.Select(u => new
            {
                u.ShowId,
                u.Theatre.TheatreName,
                u.Movie.MovieName,
                u.Movie.MovieRating,
                u.Movie.Description,
                u.ShowTime
            }).ToList();
            dataGridView1.DataSource = data;
            dataGridView1.Columns["ShowId"].Visible = false;

        }

        private void dataGridView1_CellContentClick(object sender, DataGridViewCellEventArgs e)
        {
            if (e.RowIndex < 0) return;
            var id = (int)dataGridView1.Rows[e.RowIndex].Cells["ShowId"].Value;
            var form = new SeatView(id);
           if(form.ShowDialog() == DialogResult.OK)
            {
                MessageBox.Show("Ticekt Added");
                Form1_Load(null, null); 
            }
        }
    }
}
