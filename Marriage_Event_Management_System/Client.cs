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
using System.Xml.Linq;

namespace Marriage_Event_Management_System
{
    public partial class Client : Form
    {
        public Client()
        {
            InitializeComponent();
        }

        private void button1_Click(object sender, EventArgs e)
        {
            Event ev = new Event();
            ev.Show();

        }

        private void button2_Click(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection(@"Data Source=(local);Initial Catalog=MarriageEventManagement;Integrated Security=True");

            // procedure ka PRINT message MessageBox mein dikhane ke liye
            con.InfoMessage += (s, ev) => { MessageBox.Show(ev.Message); };

            SqlCommand cmd = new SqlCommand("addclient", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@client_id", textBox1.Text);
            cmd.Parameters.AddWithValue("@name", textBox2.Text);
            cmd.Parameters.AddWithValue("@phone", textBox3.Text);
            cmd.Parameters.AddWithValue("@address", textBox4.Text);
            cmd.Parameters.AddWithValue("@detail", textBox5.Text);
            cmd.Parameters.AddWithValue("@user_id", 1);

            con.Open();
            cmd.ExecuteNonQuery();


            SqlDataAdapter da = new SqlDataAdapter("select * from client", con);
            DataTable dt = new DataTable();
            da.Fill(dt);
            dataGridView1.DataSource = dt;

            con.Close();
        }

        private void button3_Click(object sender, EventArgs e)
        {


            SqlConnection con = new SqlConnection(@"Data Source=(local);Initial Catalog=MarriageEventManagement;Integrated Security=True");
            SqlDataAdapter da = new SqlDataAdapter("select * from client", con);
            DataTable dt = new DataTable();
            da.Fill(dt);
            dataGridView1.DataSource = dt;
        }

        private void button4_Click(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection(@"Data Source=(local);Initial Catalog=MarriageEventManagement;Integrated Security=True");

            SqlCommand cmd = new SqlCommand("update client set name=@name, phone=@phone, address=@address, detail=@detail where client_id=@id", con);
            cmd.Parameters.AddWithValue("@id", textBox1.Text);
            cmd.Parameters.AddWithValue("@name", textBox2.Text);
            cmd.Parameters.AddWithValue("@phone", textBox3.Text);
            cmd.Parameters.AddWithValue("@address", textBox4.Text);
            cmd.Parameters.AddWithValue("@detail", textBox5.Text);

            con.Open();
            cmd.ExecuteNonQuery();
            MessageBox.Show("Client updated");


            SqlDataAdapter da = new SqlDataAdapter("select * from client", con);
            DataTable dt = new DataTable();
            da.Fill(dt);
            dataGridView1.DataSource = dt;

            con.Close();
        }

        private void button5_Click(object sender, EventArgs e)
        {

            SqlConnection con = new SqlConnection(@"Data Source=(local);Initial Catalog=MarriageEventManagement;Integrated Security=True");

            SqlCommand cmd = new SqlCommand("delete from client where client_id=@id", con);
            cmd.Parameters.AddWithValue("@id", textBox1.Text);

            con.Open();
            cmd.ExecuteNonQuery();
            MessageBox.Show("Client deleted");


            SqlDataAdapter da = new SqlDataAdapter("select * from client", con);
            DataTable dt = new DataTable();
            da.Fill(dt);
            dataGridView1.DataSource = dt;

            con.Close();
        }

        private void button6_Click(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection(@"Data Source=(local);Initial Catalog=MarriageEventManagement;Integrated Security=True");

            int id;

            if (!int.TryParse(textBox1.Text.Trim(), out id))
            {
                MessageBox.Show("Please enter valid Client ID");
                return;
            }

            SqlCommand cmd = new SqlCommand("SELECT * FROM Client WHERE client_id = @id", con);

            cmd.Parameters.AddWithValue("@id", id);

            SqlDataAdapter da = new SqlDataAdapter(cmd);

            DataTable dt = new DataTable();

            da.Fill(dt);

            dataGridView1.DataSource = dt;

            if (dt.Rows.Count > 0)
            {
                MessageBox.Show("Client Found");
            }
            else
            {
                MessageBox.Show("Client ID does not exist");
            }

            con.Close();
        
    }
    }
    }

