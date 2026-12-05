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
    public partial class Services : Form
    {
        public Services()
        {
            InitializeComponent();
        }

        private void button2_Click(object sender, EventArgs e)
        {
            Payment p = new Payment();
            p.Show();
        }

        private void button1_Click(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection(@"Data Source=(local);Initial Catalog=MarriageEventManagement;Integrated Security=True");
            con.Open();

           
            SqlCommand cmd1 = new SqlCommand("insert into Service values (@id, @type, @name, @cost, @desc)", con);
            cmd1.Parameters.AddWithValue("@id", textBox1.Text);
            cmd1.Parameters.AddWithValue("@type", textBox2.Text);
            cmd1.Parameters.AddWithValue("@name", textBox3.Text);
            cmd1.Parameters.AddWithValue("@cost", textBox4.Text);
            cmd1.Parameters.AddWithValue("@desc", textBox5.Text);
            cmd1.ExecuteNonQuery();

            
            SqlCommand cmd2 = new SqlCommand("insert into EventService (event_service_id, event_id, service_id) values ((select isnull(max(event_service_id), 0) + 1 from EventService), @event_id, @service_id)", con);
            cmd2.Parameters.AddWithValue("@event_id", textBox6.Text);
            cmd2.Parameters.AddWithValue("@service_id", textBox1.Text);
            cmd2.ExecuteNonQuery();

            MessageBox.Show("Service is added and alo assign");

            SqlDataAdapter da = new SqlDataAdapter("select * from EventService", con);
            DataTable dt = new DataTable();
            da.Fill(dt);
            dataGridView1.DataSource = dt;

            con.Close();
        }
    }
}
