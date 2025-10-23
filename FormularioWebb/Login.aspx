<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="FormularioWebb.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
    <link href="site.css" rel="stylesheet" runat="server" />
</head>
<body>
        <form id="form1" runat="server"><br />
          <div class="pag">
           <div class="form-container">
            <h2>Iniciar Sesion</h2>
               <asp:Image ID="ima2" runat="server" CssClass="ima2" ImageUrl="~/imagenes/login.jpg" />
            <br />
             <div class="form-group">
                <asp:Label ID="Label12" runat="server" Text="Usuario:" CssClass="form-label" AssociatedControlID="txtusuario"></asp:Label>
                <asp:TextBox ID="txtusuario" runat="server" CssClass="input-text" ></asp:TextBox>
             </div>
             <div class="form-group">
                 <asp:Label ID="Label21" runat="server" Text="Contraseña:" CssClass="form-label" AssociatedControlID="txtcontraseña"></asp:Label>
                 <asp:TextBox ID="txtcontraseña" runat="server" CssClass="input-text" ></asp:TextBox>
             </div>
             <asp:Button ID="Iniciar" runat="server" Text="iniciar" CssClass="btn-iniciar" OnClick="btnIniciar_Click" />
                    <asp:Label ID="lblMensaje" runat="server" ForeColor="Green"></asp:Label>
            </div>
           </div>
           <hr />
            <details>
             <summary>Click para registrarse</summary>
              <div class="form-agregar">
            
                    <h2 >Registrar nuevo usuario</h2><br />
                    <div class="form-group-1">
                        <asp:Label ID="Label30" runat="server" Text="Usuario:" CssClass="label-57" AssociatedControlID="txtusuario2"></asp:Label>
                        <asp:TextBox ID="txtusuario2" runat="server" CssClass="input-text12" ></asp:TextBox>
                    </div>
                    <div class="form-group-1">
                        <asp:Label ID="Label29" runat="server" Text="contrasena:" CssClass="label-57" ></asp:Label>
                        <asp:TextBox ID="txtcontraseña1" runat="server" CssClass="input-text12" ></asp:TextBox>
                    </div>
                     <asp:Button ID="Guardar" runat="server" Text="Guardar" CssClass="btn-guardar1" OnClick="BtnGuardar"/>
              </div>
            </details>
         </form>
</body>
</html>
