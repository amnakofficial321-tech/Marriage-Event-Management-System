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
    public partial class vendor : Form
    {
        public vendor()
        {
            InitializeComponent();
        }

        private void button1_Click(object sender, EventArgs e)
        {
            Booking b = new Booking();
            b.Show();
        }

        private void button2_Click(object sender, EventArgs e)
        {

            int vendorId;
            decimal rate;

            if (!int.TryParse(textBox1.Text.Trim(), out vendorId))
            {
                MessageBox.Show("Vendor ID should be a number.");
                return;
            }
            if (!decimal.TryParse(textBox6.Text.Trim(), out rate))
            {
                MessageBox.Show("Rate should be a number.");
                return;
            }
            if (textBox2.Text.Trim() == "")
            {
                MessageBox.Show("Please enter Vendor Name .");
                return;
            }

            try
            {
                SqlConnection con = new SqlConnection(@"Data Source=(local);Initial Catalog=MarriageEventManagement;Integrated Security=True");

                
                con.InfoMessage += (s, ev) => { MessageBox.Show(ev.Message); };

                SqlCommand cmd = new SqlCommand("add_vendor", con);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@vendor_id", vendorId);
                cmd.Parameters.AddWithValue("@name", textBox2.Text.Trim());
                cmd.Parameters.AddWithValue("@contact", textBox3.Text.Trim());
                cmd.Parameters.AddWithValue("@address", textBox4.Text.Trim());
                cmd.Parameters.AddWithValue("@vendor_type", textBox5.Text.Trim());
                cmd.Parameters.AddWithValue("@rate", rate);

                con.Open();
                cmd.ExecuteNonQuery();

                SqlDataAdapter da = new SqlDataAdapter("select * from vendor", con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                dataGridView1.DataSource = dt;

                con.Close();
            }
            catch (SqlException)
            {
                MessageBox.Show("This id does not exit therefore vendor is not added.");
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
                SqlDataAdapter da = new SqlDataAdapter("select * from vendor", con);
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
            int vendorId;
            decimal rate;

            if (!int.TryParse(textBox1.Text.Trim(), out vendorId))
            {
                MessageBox.Show("Vendor ID should be a number");
                return;
            }
            if (!decimal.TryParse(textBox6.Text.Trim(), out rate))
            {
                MessageBox.Show("Rate should be a number.");
                return;
            }

            try
            {
                SqlConnection con = new SqlConnection(@"Data Source=(local);Initial Catalog=MarriageEventManagement;Integrated Security=True");

                SqlCommand cmd = new SqlCommand("update vendor set name=@name, contact=@contact, address=@address, vendor_type=@vendor_type, rate=@rate where vendor_id=@id", con);
                cmd.Parameters.AddWithValue("@id", vendorId);
                cmd.Parameters.AddWithValue("@name", textBox2.Text.Trim());
                cmd.Parameters.AddWithValue("@contact", textBox3.Text.Trim());
                cmd.Parameters.AddWithValue("@address", textBox4.Text.Trim());
                cmd.Parameters.AddWithValue("@vendor_type", textBox5.Text.Trim());
                cmd.Parameters.AddWithValue("@rate", rate);

                con.Open();
                int rows = cmd.ExecuteNonQuery();

                if (rows > 0)
                    MessageBox.Show("Vendor updated");
                else
                    MessageBox.Show("This vendor id does not exist.");

               
                SqlDataAdapter da = new SqlDataAdapter("select * from vendor", con);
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
            int vendorId;
            if (!int.TryParse(textBox1.Text.Trim(), out vendorId))
            {
                MessageBox.Show("Vendor ID should be a number.");
                return;
            }

            try
            {
                SqlConnection con = new SqlConnection(@"Data Source=(local);Initial Catalog=MarriageEventManagement;Integrated Security=True");

                SqlCommand cmd = new SqlCommand("delete from vendor where vendor_id=@id", con);
                cmd.Parameters.AddWithValue("@id", vendorId);

                con.Open();
                int rows = cmd.ExecuteNonQuery();

                if (rows > 0)
                    MessageBox.Show("Vendor deleted");
                else
                    MessageBox.Show("This id does not exist.");

                
                SqlDataAdapter da = new SqlDataAdapter("select * from vendor", con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                dataGridView1.DataSource = dt;

                con.Close();
            }
            catch (SqlException)
            {
                MessageBox.Show("The vendor is not deleted.");
            }
            catch (Exception ex)
            {
                MessageBox.Show("Error: " + ex.Message);
            }
        }
    }
}
