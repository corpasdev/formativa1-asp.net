using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Formativa1
{
    public partial class _Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnEnviar_Click(object sender, EventArgs e)
        {
            // Validar que todos los campos estén completos
            if (string.IsNullOrWhiteSpace(txtCedula.Text) || 
                string.IsNullOrWhiteSpace(txtNombre.Text) || 
                string.IsNullOrWhiteSpace(txtApellido.Text))
            {
                // Mostrar mensaje de error
                lblMensaje.Text = "Por favor complete todos los campos";
                lblMensaje.CssClass = "alert alert-danger";
                lblMensaje.Visible = true;
            }
            // Validar que la cédula solo contenga números
            else if (!System.Text.RegularExpressions.Regex.IsMatch(txtCedula.Text, @"^[0-9]+$"))
            {
                // Mostrar mensaje de error para cédula inválida
                lblMensaje.Text = "La cédula solo debe contener números";
                lblMensaje.CssClass = "alert alert-danger";
                lblMensaje.Visible = true;
            }
            else
            {
                // Mostrar mensaje de éxito
                lblMensaje.Text = "Datos recibidos correctamente";
                lblMensaje.CssClass = "alert alert-success";
                lblMensaje.Visible = true;
            }
        }
    }
}