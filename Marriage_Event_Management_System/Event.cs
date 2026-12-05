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
using static System.Windows.Forms.VisualStyles.VisualStyleElement;

namespace Marriage_Event_Management_System
{
    public partial class Event : Form
    {
        public Event()
        {
            InitializeComponent();
        }

        private void button1_Click(object sender, EventArgs e)
        {
            vendor v=new vendor();  
            v.Show();
        }

        private void button3_Click(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection(@"Data Source=(local);Initial Catalog=MarriageEventManagement;Integrated Security=True");
            SqlDataAdapter da = new SqlDataAdapter("select * from event", con);
            DataTable dt = new DataTable();
            da.Fill(dt);
            dataGridView1.DataSource = dt;
        }

        private void button2_Click(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection(@"Data Source=(local);Initial Catalog=MarriageEventManagement;Integrated Security=True");

        
            con.InfoMessage += (s, ev) => { MessageBox.Show(ev.Message); };

            SqlCommand cmd = new SqlCommand("add_event", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@event_id", textBox1.Text);
            cmd.Parameters.AddWithValue("@name", comboBox1.Text);
            cmd.Parameters.AddWithValue("@date", dateTimePicker1.Value.Date);
            cmd.Parameters.AddWithValue("@venue_id", textBox4.Text);
            cmd.Parameters.AddWithValue("@client_id", textBox2.Text);

            con.Open();
            cmd.ExecuteNonQuery();

    
            SqlDataAdapter da = new SqlDataAdapter("select * from event", con);
            DataTable dt = new DataTable();
            da.Fill(dt);
            dataGridView1.DataSource = dt;

            con.Close();
        }

        private void button4_Click(object sender, EventArgs e)
        {
            int eventId, venueId, clientId;
            DateTime date;

            if (!int.TryParse(textBox1.Text.Trim(), out eventId) ||
                !int.TryParse(textBox4.Text.Trim(), out venueId) ||
                !int.TryParse(textBox2.Text.Trim(), out clientId))
            {
                MessageBox.Show("Event ID, Venue ID and  Client ID should be a number.");
                return;
            }
            if (!DateTime.TryParse(dateTimePicker1.Text.Trim(), out date))
            {
                MessageBox.Show("Date should be correct : like 2027-06-15");
                return;
            }

            try
            {
                SqlConnection con = new SqlConnection(@"Data Source=(local);Initial Catalog=MarriageEventManagement;Integrated Security=True");

                SqlCommand cmd = new SqlCommand("update event set name=@name, [date]=@date, venue_id=@venue_id, client_id=@client_id where event_id=@id", con);
                cmd.Parameters.AddWithValue("@id", eventId);
                cmd.Parameters.AddWithValue("@name", comboBox1.Text.Trim());
                cmd.Parameters.AddWithValue("@date", date);
                cmd.Parameters.AddWithValue("@venue_id", venueId);
                cmd.Parameters.AddWithValue("@client_id", clientId);

                con.Open();
                int rows = cmd.ExecuteNonQuery();

                if (rows > 0)
                    MessageBox.Show("Event updated");
                else
                    MessageBox.Show("Yeh Event ID maujood nahi hai.");

               
                SqlDataAdapter da = new SqlDataAdapter("select * from event", con);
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
        private void button5_Click(object sender, EventArgs e)
        {


            SqlConnection con = new SqlConnection(@"Data Source=(local);Initial Catalog=MarriageEventManagement;Integrated Security=True");

            SqlCommand cmd = new SqlCommand("delete from event where event_id=@id", con);
            cmd.Parameters.AddWithValue("@id", textBox1.Text);

            con.Open();
            cmd.ExecuteNonQuery();
            MessageBox.Show("Event deleted");

            SqlDataAdapter da = new SqlDataAdapter("select * from event", con);
            DataTable dt = new DataTable();
            da.Fill(dt);
            dataGridView1.DataSource = dt;

            con.Close();
        }

       
    }
}
