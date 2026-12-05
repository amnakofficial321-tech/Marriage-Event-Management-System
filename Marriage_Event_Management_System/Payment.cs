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
    public partial class Payment : Form
    {
        public Payment()
        {
            InitializeComponent();
        }

        private void button2_Click(object sender, EventArgs e)
        {
            Report r = new Report();
            r.Show();
        }

        private void button1_Click(object sender, EventArgs e)
        {
            try
            {
                SqlConnection con = new SqlConnection(@"Data Source=(local);Initial Catalog=MarriageEventManagement;Integrated Security=True");

                SqlCommand cmd = new SqlCommand("insert into Payment values (@payment_id, @booking_id, @vendor_id, @client_id, @amount, @date, @type, @status)", con);
                cmd.Parameters.AddWithValue("@payment_id", textBox1.Text);
                cmd.Parameters.AddWithValue("@booking_id", textBox4.Text);
                cmd.Parameters.AddWithValue("@vendor_id", textBox2.Text);
                cmd.Parameters.AddWithValue("@client_id", textBox3.Text);
                cmd.Parameters.AddWithValue("@amount", textBox6.Text);
                cmd.Parameters.AddWithValue("@date", Convert.ToDateTime(textBox7.Text));
                cmd.Parameters.AddWithValue("@type", textBox8.Text);
                cmd.Parameters.AddWithValue("@status", textBox9.Text);

                con.Open();
                cmd.ExecuteNonQuery();
                MessageBox.Show("Payment save Successfully!");

                SqlDataAdapter da = new SqlDataAdapter("select * from Payment", con);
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
