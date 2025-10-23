using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Reflection;
using System.Security.Policy;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using static System.Net.Mime.MediaTypeNames;

namespace FormularioWebb
{
    public partial class Login : System.Web.UI.Page
    {

        string conexion = System.Configuration.ConfigurationManager.ConnectionStrings["ConexionBD"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {

            }
        }
        protected void btnIniciar_Click(object sender, EventArgs e)
        {
            string usuario = txtusuario.Text;
            string contraseña = txtcontraseña.Text;

            string conexion = System.Configuration.ConfigurationManager.ConnectionStrings["ConexionBD"].ConnectionString;
            using(SqlConnection conn = new SqlConnection(conexion))
            {
                conn.Open();
                string query = "Select count(*) from Registro where usuario = @usuario and Contraseña = @contraseña";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@usuario", usuario);
                cmd.Parameters.AddWithValue("@contraseña", contraseña);
                int count = Convert.ToInt32(cmd.ExecuteScalar());
                if (count > 0)
                {
                    Response.Redirect("WebForm1.aspx");
                }
                else
                {
                    Response.Write("Usuario o contraseña incorrectos");
                }
            }
        }
        protected void BtnGuardar(object sender, EventArgs e)
        {
            string usuario = txtusuario2.Text;
            string contraseña = txtcontraseña1.Text;

            string conexion = System.Configuration.ConfigurationManager.ConnectionStrings["ConexionBD"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(conexion))
            {
                conn.Open();
                string query = "Insert into Registro values (@usuario, @contraseña)";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@usuario", usuario);
                cmd.Parameters.AddWithValue("@contraseña", contraseña);
                cmd.ExecuteScalar();
                lblMensaje.Text = "Registro guardado.";

            }

        }


    }
}