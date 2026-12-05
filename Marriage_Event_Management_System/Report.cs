using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;

namespace Marriage_Event_Management_System
{
    public partial class Report : Form
    {
        public Report()
        {
            InitializeComponent();
        }

        private void Report_Load(object sender, EventArgs e)
        {

        }

        private void button5_Click(object sender, EventArgs e)
        {
            Thanks t=new Thanks();
            t.Show();
        }

        private void button1_Click(object sender, EventArgs e)
        {
            try
            {
                SqlConnection con = new SqlConnection(@"Data Source=(local);Initial Catalog=MarriageEventManagement;Integrated Security=True");

                SqlDataAdapter da = new SqlDataAdapter("select e.event_id, e.name as event_name, e.[date], e.venue_id, c.name as client_name from event e join client c on e.client_id = c.client_id", con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                dataGridView1.DataSource = dt;
            }
            catch (Exception ex)
            {
                MessageBox.Show("Error: " + ex.Message);
            }
        }

        private void button2_Click(object sender, EventArgs e)
        {
            try
            {
                SqlConnection con = new SqlConnection(@"Data Source=(local);Initial Catalog=MarriageEventManagement;Integrated Security=True");

                SqlDataAdapter da = new SqlDataAdapter("select c.name as client_name, p.* from Payment p join client c on p.client_id = c.client_id", con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                dataGridView1.DataSource = dt;
            }
            catch (Exception ex)
            {
                MessageBox.Show("Error: " + ex.Message);
            }
        }

        private void button3_Click(object sender, EventArgs e)
        {

            try
            {
                SqlConnection con = new SqlConnection(@"Data Source=(local);Initial Catalog=MarriageEventManagement;Integrated Security=True");

                SqlDataAdapter da = new SqlDataAdapter("select v.name as vendor_name, p.* from Payment p join vendor v on p.vendor_id = v.vendor_id", con);
    
                DataTable dt = new DataTable();
                da.Fill(dt);
                dataGridView1.DataSource = dt;
            }
            catch (Exception ex)
            {
                MessageBox.Show("Error: " + ex.Message);
            }
        }

        private void button4_Click(object sender, EventArgs e)
        {

            try
            {
                SqlConnection con = new SqlConnection(@"Data Source=(local);Initial Catalog=MarriageEventManagement;Integrated Security=True");

                SqlDataAdapter da = new SqlDataAdapter("select e.event_id, e.name as event_name, e.[date], c.name as client_name, b.booking_id, b.advance_payment, b.remaining_amount, b.status, s.name as service_name from event e join client c on e.client_id = c.client_id left join Booking b on b.event_id = e.event_id left join EventService es on es.event_id = e.event_id left join Service s on s.service_id = es.service_id", con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                dataGridView1.DataSource = dt;
            }
            catch (Exception ex)
            {
                MessageBox.Show("Error: " + ex.Message);
            }
        }
    }
}
