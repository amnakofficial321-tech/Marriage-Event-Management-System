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
    public partial class Booking : Form
    {
        public Booking()
        {
            InitializeComponent();
        }

        private void button2_Click(object sender, EventArgs e)
        {
            Services s = new Services();
            s.Show();
        }

        private void button1_Click(object sender, EventArgs e)
        {

            int bookingId, venueId, vendorId, clientId, eventId;
            decimal advance, remaining;
            DateTime date;

          
            if (!int.TryParse(textBox1.Text.Trim(), out bookingId) ||
                !int.TryParse(textBox2.Text.Trim(), out venueId) ||
                !int.TryParse(textBox3.Text.Trim(), out vendorId) ||
                !int.TryParse(textBox4.Text.Trim(), out clientId) ||
                !int.TryParse(textBox5.Text.Trim(), out eventId))
            {
                MessageBox.Show("Booking ID, Venue ID, Vendor ID, Client ID and Event ID should be a number.");
                return;
            }
            if (!decimal.TryParse(textBox7.Text.Trim(), out advance) ||
                !decimal.TryParse(textBox8.Text.Trim(), out remaining))
            {
                MessageBox.Show("Advance Payment and Remaining Amount should be a number.");
                return;
            }
            if (!DateTime.TryParse(textBox6.Text.Trim(), out date))
            {
                MessageBox.Show("Date should be correct, like 2027-06-15");
                return;
            }
            if (textBox9.Text.Trim() == "")
            {
                MessageBox.Show(" Write Status.");
                return;
            }

            try
            {
                SqlConnection con = new SqlConnection(@"Data Source=(local);Initial Catalog=MarriageEventManagement;Integrated Security=True");

                SqlCommand cmd = new SqlCommand("insert into Booking (booking_id, venue_id, vendor_id, client_id, event_id, [date], advance_payment, remaining_amount, status) values (@booking_id, @venue_id, @vendor_id, @client_id, @event_id, @date, @advance, @remaining, @status)", con);
                cmd.Parameters.AddWithValue("@booking_id", bookingId);
                cmd.Parameters.AddWithValue("@venue_id", venueId);
                cmd.Parameters.AddWithValue("@vendor_id", vendorId);
                cmd.Parameters.AddWithValue("@client_id", clientId);
                cmd.Parameters.AddWithValue("@event_id", eventId);
                cmd.Parameters.AddWithValue("@date", date);
                cmd.Parameters.AddWithValue("@advance", advance);
                cmd.Parameters.AddWithValue("@remaining", remaining);
                cmd.Parameters.AddWithValue("@status", textBox9.Text.Trim());

                con.Open();
                cmd.ExecuteNonQuery();
                MessageBox.Show("Booking Successfully!");

                SqlDataAdapter da = new SqlDataAdapter("select * from Booking", con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                dataGridView1.DataSource = dt;

                con.Close();
            }
           
            catch (Exception ex)
            {
                MessageBox.Show("Error: " + ex.Message);
            }
        }
    }
}
