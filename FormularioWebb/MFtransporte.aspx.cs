using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace FormularioWebb
{
    public partial class MFtransporte : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
            }
        }
        protected void btnActualizar_Click(object sender, EventArgs e)
        {
            
        }
        protected void btnEnviar_Click(object sender, EventArgs e)
        {
            string tienda = txtTienda.Text;
            string telefono = txtTelefono.Text;
            string size = txtSize.Text;
            decimal cantidad = decimal.Parse(txtCantidad.Text);
            decimal precio = decimal.Parse(txtPrecio.Text);
            decimal descuento = decimal.Parse(txtDescuento.Text);
            decimal total = cantidad * precio;

            Tabla.Rows.Add(tienda,telefono,size,cantidad,precio,descuento,total);
            Gridview1.DataSource = Tabla;
            Gridview1.DataBind();

            // Limpiar campos
            txtTienda.Text = txtTelefono.Text = txtSize.Text = txtPrecio.Text = txtCantidad.Text = "";
            txtDescuento.Text = "";

        }
        private DataTable Tabla
        {
            get
            {
                if (Session["TablaDatos"] == null)
                {
                    DataTable dt = new DataTable();
                    dt.Columns.Add("Tienda");
                    dt.Columns.Add("Teléfono");
                    dt.Columns.Add("Size");
                    dt.Columns.Add("Cantidad");
                    dt.Columns.Add("Precio");
                    dt.Columns.Add("Descuento");
                    dt.Columns.Add("Total");
                    Session["TablaDatos"] = dt;

                }
                return (DataTable)Session["TablaDatos"];
            }
        }
    }
}