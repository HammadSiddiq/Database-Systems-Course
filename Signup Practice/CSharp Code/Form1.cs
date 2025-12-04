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

namespace signup_practice
{
    public partial class Form1 : Form
    {
        public Form1()
        {
            InitializeComponent();
        }

        private void Form1_Load(object sender, EventArgs e)
        {

        }

        private void label2_Click(object sender, EventArgs e)
        {

        }

        private void txtName_TextChanged(object sender, EventArgs e)
        {

        }

        private void btnSignUp_Click(object sender, EventArgs e)
        {
            SqlConnection conn = new SqlConnection("Data Source=LAPTOP-VDJOAL80\\SQLEXPRESS;Initial Catalog=TEST;Integrated Security=True;Encrypt=False");
            conn.Open();

            MessageBox.Show("Connection Opened Successfully.");
            SqlCommand cmd;
            string name = txtName.Text;
            string username = txtUsername.Text;
            string password = txtPassword.Text;
            string query = "Insert into Users Values('" + name + "','" + username + "', '" + password + "')";

            cmd = new SqlCommand(query, conn);
            cmd.ExecuteNonQuery();
            cmd.Dispose();
            conn.Close();


                
        }
    }
}
