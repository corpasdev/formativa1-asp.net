using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Formativa1
{
    public partial class Ejercicio3 : Page
    {
        // URLs de los buscadores
        private readonly Dictionary<string, string> urlsBuscadores = new Dictionary<string, string>
        {
            { "Google", "https://www.google.com" },
            { "Bing", "https://www.bing.com" },
            { "Yahoo", "https://www.yahoo.com" },
            { "Baidu", "https://www.baidu.com" }
        };
        
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Limpiar el mensaje al cargar la página por primera vez
                lblRedirectMsg.Text = "";
            }
        }
        
        protected void btnIr_Click(object sender, EventArgs e)
        {
            try
            {
                // Validar que se haya seleccionado un buscador
                string buscadorSeleccionado = ObtenerBuscadorSeleccionado();
                
                if (string.IsNullOrEmpty(buscadorSeleccionado))
                {
                    // Mostrar mensaje de validación
                    lblRedirectMsg.Text = "Seleccione un buscador";
                    lblRedirectMsg.ForeColor = System.Drawing.Color.Red;
                    return;
                }
                
                // Obtener la URL del buscador seleccionado
                string urlDestino = urlsBuscadores[buscadorSeleccionado];
                
                // Mostrar mensaje de redirección
                lblRedirectMsg.Text = $"Redirigiendo a {buscadorSeleccionado}...";
                lblRedirectMsg.ForeColor = System.Drawing.Color.Green;
                
                // Redirigir al buscador seleccionado
                Response.Redirect(urlDestino, false);
            }
            catch (Exception ex)
            {
                // Manejo de errores
                lblRedirectMsg.Text = "Error al procesar la redirección: " + ex.Message;
                lblRedirectMsg.ForeColor = System.Drawing.Color.Red;
            }
        }
        
        private string ObtenerBuscadorSeleccionado()
        {
            if (rbGoogle.Checked)
                return "Google";
            else if (rbBing.Checked)
                return "Bing";
            else if (rbYahoo.Checked)
                return "Yahoo";
            else if (rbBaidu.Checked)
                return "Baidu";
            else
                return string.Empty;
        }
    }
}