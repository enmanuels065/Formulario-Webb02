using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace FormularioWebb
{
    public partial class WebForm1 : Login
    {
        string conexion = System.Configuration.ConfigurationManager.ConnectionStrings["ConexionBD"].ConnectionString;


        protected void Page1_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
            }
        }
        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            string nombre = txtNombre.Text;
            string correo = txtCorreo.Text;
            string telefono = txtTelefono.Text;
            int edad = int.Parse(txtEdad.Text);

            string conexion = System.Configuration.ConfigurationManager.ConnectionStrings["ConexionBD"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(conexion))
            {
                string query = "Insert into Usuario (Nombre, Correo, Telefono, Edad) values (@Nombre, @Correo, @Telefono, @Edad)";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@Nombre", nombre);
                cmd.Parameters.AddWithValue("@Correo", correo);
                cmd.Parameters.AddWithValue("@Telefono", telefono);
                cmd.Parameters.AddWithValue("@Edad", edad);

                conn.Open();
                cmd.ExecuteNonQuery();
                conn.Close();
            }
            lblMensaje.Text = "Datos guardados correctamente";

            txtNombre.Text = "";
            txtCorreo.Text = "";
            txtTelefono.Text = "";
            txtEdad.Text = "";

            CargarDatos();
        }
        
        protected void btnMostrar_Click(object sender, EventArgs e)
        {
            CargarDatos();
        }
        private void CargarDatos()
        {
            string conexion = System.Configuration.ConfigurationManager.ConnectionStrings["ConexionBD"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(conexion))
            {
                string query = "Select * from Usuario";
                SqlCommand cmd = new SqlCommand(query, conn);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                Gridview1.DataSource = dt;
                Gridview1.DataBind();
            }
        }
        protected void btnEliminar_Click(object sender, EventArgs e)
        {
            string conexion = System.Configuration.ConfigurationManager.ConnectionStrings["ConexionBD"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(conexion))
            {
                conn.Open();
                string query = "delete from Usuario where id = (@id)";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@id", txtid.Text);
                cmd.ExecuteScalar();
                CargarDatos();
            }
            txtNombre.Text = "";
        }
        protected void btnleer_Click(object sender, EventArgs e)
        {
            CargarDatos();
        }
        protected void btnactualizar_Click(object sender, EventArgs e)
        {
            using(SqlConnection conn = new SqlConnection(conexion))
            {
                string query = "update usuario set nombre=@nombre, correo=@correo, telefono=@telefono, edad=@edad where id=@id";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@id",txtid.Text);
                cmd.Parameters.AddWithValue("@nombre",txtNombre.Text);
                cmd.Parameters.AddWithValue("@correo",txtCorreo.Text);
                cmd.Parameters.AddWithValue("@telefono",txtTelefono.Text);
                cmd.Parameters.AddWithValue("edad",txtEdad.Text);
                conn.Open();
                cmd.ExecuteNonQuery();

                int filas = cmd.ExecuteNonQuery();
                lblMensaje.Text = filas > 0 ? "Registro eliminado correctamente." : "Nose encontro el id.";
                CargarDatos();
            }
        }
        protected void image2_Click(object sender, EventArgs e)
        {
            Response.Redirect("Login.aspx");
        }
        protected void btntransporte_Click(object sender, EventArgs e)
        {
            Response.Redirect("MFtransporte.aspx");

        }
    }

}