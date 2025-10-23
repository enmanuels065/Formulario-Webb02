<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MFtransporte.aspx.cs" Inherits="FormularioWebb.MFtransporte" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/2000/svg">
<head runat="server">
    <meta charset="UTF-8" />
    <title>MF Transporte</title>
    <style>
        body {
                margin: 0;
                padding: 0;
                background-image: url('imagenes/logoe.png'); /* Cambia por tu ruta real */
                background-size: cover; /* Hace que la imagen ocupe todo */
                background-position: center;
                background-repeat: no-repeat;
                height: 100vh;
                display: flex;
                justify-content: center;
                align-items: center;
                font-family: Arial, sans-serif;
        }

        .formulario {
                background-color: rgba(255, 255, 255, 0.85); /* Fondo blanco semi-transparente */
                padding: 80px;
                border-radius: 8px;
                width: 500px;
                text-align: center;
        }

        input, textarea, button {
                width: 100%;
                padding: 8px;
                margin: 5px 0;
                border-radius: 4px;
                border: 1px solid #ccc;
        }

        button {
                background-color: #28a745;
                color: white;
                cursor: pointer;
        }
       .btn-1 {
        background-color: #ffc107;
        color: white;
        cursor: pointer;
       }
       .btn-2 {
        background-color: #28a745;
        color: white;
        cursor: pointer;
       }
       .GridView1 th{
        background-color: #0b84ff;
        color: #fff;
        font-weight: 400;
        font-size: 13px;
        padding: 10px 12px;
        border-bottom: 3px solid rgba(0,0,0,0.04);
       }
       .GridView1 tr:nth-child(odd) td{
        background: #fbfdff;
       }
       .grid-container{
           margin-top: 20px;
           width:80%;
       }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="formulario">
            <h1>MF TRANSPORTE</h1>
            <p>Formulario de cotización</p>
            <asp:TextBox ID="txtTienda" runat="server" Placeholder="Tienda"></asp:TextBox>
            <asp:TextBox ID="txtTelefono" runat="server" Placeholder="Telefono"></asp:TextBox>
            <asp:TextBox ID="txtSize" runat="server" Placeholder="Size"></asp:TextBox>
            <asp:TextBox ID="txtPrecio" runat="server" Placeholder="Precio"></asp:TextBox>
            <asp:TextBox ID="txtCantidad" runat="server" Placeholder="Cantidad"></asp:TextBox>
            <asp:TextBox ID="txtDescuento" runat="server" Placeholder="Descuento"></asp:TextBox>
            <asp:TextBox ID="txtID" runat="server" Placeholder="ID"></asp:TextBox>
            <asp:Button ID="btnEnviar" CssClass="btn-2" runat="server" Text="Enviar" OnClick="btnEnviar_Click" />
            <asp:Button ID="btnActualizar" CssClass="btn-1" runat="server" Text="Actualizar" />
            <hr />
            <h2>Descripción</h2>
            <asp:GridView ID="Gridview1" runat="server" CssClass="GridView1" AutoGenerateColumns="true"  BorderStyle="Solid" BorderWidth="1px"/><br /><br />
       </div>
    </form>
</body>
</html>

