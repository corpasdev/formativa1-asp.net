<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Formativa1._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <main>
        <div class="container">
            <div class="row">
                <div class="col-md-6 offset-md-3">
                    <h2>Formulario de Datos Básicos (Ejercicio 1)</h2>
                    <div class="form-group mb-3">
                        <label for="txtCedula">Cédula:</label>
                        <asp:TextBox ID="txtCedula" runat="server" CssClass="form-control" placeholder="Ingrese su cédula"></asp:TextBox>
                    </div>
                    <div class="form-group mb-3">
                        <label for="txtNombre">Nombre:</label>
                        <asp:TextBox ID="txtNombre" runat="server" CssClass="form-control" placeholder="Ingrese su nombre"></asp:TextBox>
                    </div>
                    <div class="form-group mb-3">
                        <label for="txtApellido">Apellido:</label>
                        <asp:TextBox ID="txtApellido" runat="server" CssClass="form-control" placeholder="Ingrese su apellido"></asp:TextBox>
                    </div>
                    <div class="form-group mb-3">
                        <asp:Button ID="btnEnviar" runat="server" Text="Enviar" CssClass="btn btn-primary" OnClick="btnEnviar_Click" />
                    </div>
                    <div class="form-group" style="margin-top: 40px">
                        <asp:Label ID="lblMensaje" runat="server" CssClass="alert" Visible="false"></asp:Label>
                    </div>
                </div>
            </div>
        </div>
    </main>

</asp:Content>
