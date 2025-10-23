<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="FormularioWebb.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
  <head runat="server">
    <title></title>
    <link href="site.css" rel="stylesheet" runat="server" />
  </head>
  <body>
   
     <form id="form1" runat="server">
         <asp:ImageButton ID="Image2" runat="server" ImageUrl="~/imagenes/icono-volver.png" OnClick="image2_Click" />
         
        <div class="pag">
         <div class="form-container">
            <h2>Formulario de Registro</h2>
            <div class="form-group">
                <asp:Label ID="Label11" runat="server" Text="Id:" CssClass="form-label" AssociatedControlID="txtid"></asp:Label>
                <asp:TextBox ID="txtid" runat="server" CssClass="input-text" ></asp:TextBox>
            </div>
            <div class="form-group">
                <asp:Label ID="Label1" runat="server" Text="Nombre:" CssClass="form-label" AssociatedControlID="txtNombre"></asp:Label>
                <asp:TextBox ID="txtNombre" runat="server" CssClass="input-text" ></asp:TextBox>
            </div>
            <div class="form-group">
                <asp:Label ID="Label5" runat="server" Text="Correo:" CssClass="form-label" AssociatedControlID="txtCorreo"></asp:Label>
                <asp:TextBox ID="txtCorreo" runat="server" CssClass="input-text" TextMode="Email"></asp:TextBox>
            </div>
            <div class="form-group">
                <asp:Label ID="Label2" runat="server" Text="Telefono:" CssClass="form-label" AssociatedControlID="txtTelefono"></asp:Label>
                <asp:TextBox ID="txtTelefono" runat="server" CssClass="input-text"></asp:TextBox>
            </div>                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          
            <div class="form-group">
                <asp:Label ID="Label3" runat="server" Text="Edad:" CssClass="form-label" AssociatedControlID="txtEdad"></asp:Label>
                <asp:TextBox ID="txtEdad" runat="server" CssClass="input-text" TextMode="Number"></asp:TextBox>
            </div>
            <asp:Button ID="btnGuardar" runat="server" Text="Guardar" CssClass="btn-guardar" OnClick="btnGuardar_Click" />
            <asp:Button ID="btnLeer" runat="server" Text="Leer" CssClass="btn-leer" OnClick="btnleer_Click" />
            <asp:Button ID="btnEliminar" runat="server" Text="Eliminar" CssClass="btn-eliminar" OnClick="btnEliminar_Click" />
            <asp:Button ID="btnActualizar" runat="server" Text="Actualizar" CssClass="btn-actualizar" OnClick="btnactualizar_Click" />
            <br /><br />
            <asp:Label ID="lblMensaje" runat="server" ForeColor="Green"></asp:Label>
       </div>
      </div>
        <div>
            <hr class="separator"/>
            <h2>Registro Guardados</h2>
            <asp:GridView ID="Gridview1" runat="server" CssClass="gridview" AutoGenerateColumns="true" /><br /><br />
            <asp:Button ID="Button1" runat="server" Text="Guardar"  OnClick="btntransporte_Click" />
        </div>
   </form>
 </body>
</html>
